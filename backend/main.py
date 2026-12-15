import asyncio
import os
import time
from contextlib import asynccontextmanager
from datetime import datetime, timedelta, timezone
from pathlib import Path

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from fastapi.middleware.gzip import GZipMiddleware
from fastapi.responses import HTMLResponse
from fastapi.staticfiles import StaticFiles

import dis_api
import veri
from veri import BOLGELER, ILLER

# DATABASE_URL varsa veritabanı, yoksa CSV (bkz. veri.py)
VERITABANI = bool(veri.DATABASE_URL)

# İSPARK ve İzmir verisi kaç dakikada bir çekilir. DIS_API_DAKIKA=0 yazılırsa (.env) hiç çekilmez.
DIS_API_DAKIKA = int(os.getenv("DIS_API_DAKIKA", "5"))


async def dis_api_dongusu():
    """Sunucu çalıştığı sürece belediye API'lerinden canlı veriyi çekip veritabanına yazar."""
    while True:
        await asyncio.to_thread(dis_api.hepsini_guncelle)   # sunucuyu bekletmemek için ayrı iş parçacığında
        ONBELLEK["zaman"] = 0                                 # yeni veri hemen görünsün
        await asyncio.sleep(DIS_API_DAKIKA * 60)


@asynccontextmanager
async def omur(app):
    gorev = asyncio.create_task(dis_api_dongusu()) if VERITABANI and DIS_API_DAKIKA > 0 else None
    yield
    if gorev:
        gorev.cancel()
    veri.kapat()


app = FastAPI(
    lifespan=omur,
    title="Otopark Bilgi Sistemi",
    description="Türkiye geneli otopark doluluk bilgi sistemi API'si",
    version="0.3.0",
)

# Frontend farklı bir adresten (ör. Live Server) istek atabilsin diye
app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["GET"], allow_headers=["*"])
# Yanıtlar sıkıştırılır: bütün otoparklar ~590 KB yerine ~60 KB (telefonda mobil veriyle fark eder)
app.add_middleware(GZipMiddleware, minimum_size=1000)

CSV_OTOPARKLAR = None if VERITABANI else veri.otoparklari_yukle()

# Türkiye 2016'dan beri yaz/kış saati uygulamıyor, her zaman UTC+3
TURKIYE_SAATI = timezone(timedelta(hours=3))


def acik_mi(saatler, simdi=None):
    """CSV modu için. Veritabanı modunda açık/kapalı veritabanından gelir (resmi tatilleri de bilir)."""
    simdi = simdi or datetime.now(TURKIYE_SAATI)
    if simdi.weekday() >= 5 and not saatler["hafta_sonu_acik"]:
        return False
    if saatler["yirmi_dort_saat"]:
        return True
    saat = simdi.strftime("%H:%M")
    if saatler["acilis"] <= saatler["kapanis"]:
        return saatler["acilis"] <= saat < saatler["kapanis"]
    return saat >= saatler["acilis"] or saat < saatler["kapanis"]  # gece yarısını geçen saatler (ör. 18:00–02:00)


# Bütün otoparkların listesi kısa süre bellekte tutulur: site her açıldığında Supabase'e gidilmez
# (sorgu ~0,4 sn sürüyor). Doluluk zaten en sık 5 dakikada bir değişiyor.
ONBELLEK_SANIYE = 20
ONBELLEK = {"zaman": 0.0, "veri": None}


def otoparklar(otopark_id=None, plaka=None, bolge_id=None, profil=None):
    """Otoparkları seçili kaynaktan, aynı biçimde döndürür."""
    if VERITABANI:
        hepsi = otopark_id is None and plaka is None and bolge_id is None and profil is None
        if hepsi and time.monotonic() - ONBELLEK["zaman"] < ONBELLEK_SANIYE:
            return ONBELLEK["veri"]
        try:
            sonuc = veri.otoparklari_db(otopark_id, plaka, bolge_id, profil)
        except Exception as hata:  # veritabanı kapalı, şifre yanlış vb.
            raise HTTPException(status_code=503, detail=f"Veritabanına bağlanılamadı: {type(hata).__name__}")
        if hepsi:
            ONBELLEK.update(zaman=time.monotonic(), veri=sonuc)
        return sonuc

    sonuc = CSV_OTOPARKLAR
    if otopark_id is not None:
        sonuc = [o for o in sonuc if o["id"] == otopark_id]
    if plaka is not None:
        sonuc = [o for o in sonuc if o["plaka"] == plaka]
    if bolge_id is not None:
        sonuc = [o for o in sonuc if ILLER[o["plaka"]][1] == bolge_id]
    if profil is not None:
        sonuc = [o for o in sonuc if o["profil"] == profil]
    return [{**o, "acik_mi": acik_mi(o["calisma_saatleri"])} for o in sonuc]


def api_illeri():
    if VERITABANI:
        try:
            return veri.api_illeri_db()
        except Exception as hata:
            raise HTTPException(status_code=503, detail=f"Veritabanına bağlanılamadı: {type(hata).__name__}")
    return veri.API_ILLERI


@app.get("/api/durum")
def durum():
    """Backend hangi kaynağı kullanıyor, veritabanına ulaşılabiliyor mu?"""
    if not VERITABANI:
        return {"kaynak": "csv", "otopark_sayisi": len(CSV_OTOPARKLAR)}
    liste = otoparklar()
    return {
        "kaynak": "veritabani",
        "otopark_sayisi": len(liste),
        "doluluk_verisi_olan": sum(o["doluluk_orani"] is not None for o in liste),
        "canli_otopark": sum(o["kaynak"] != "simulasyon" for o in liste),
        "dis_api": dis_api.SON_DURUM or "henüz çalışmadı",
        "dis_api_aralik_dakika": DIS_API_DAKIKA,
    }


@app.get("/api/bolgeler")
def bolgeleri_getir():
    liste = otoparklar()
    sonuc = []
    for bolge_id, ad in BOLGELER.items():
        il_sayisi = sum(1 for _, b in ILLER.values() if b == bolge_id)
        otopark_sayisi = sum(1 for o in liste if ILLER[o["plaka"]][1] == bolge_id)
        sonuc.append({"id": bolge_id, "ad": ad, "il_sayisi": il_sayisi, "otopark_sayisi": otopark_sayisi})
    return sonuc


@app.get("/api/sehirler")
def sehirleri_getir(bolge_id: int | None = None):
    liste, api = otoparklar(), api_illeri()
    sonuc = []
    for plaka, (ad, b_id) in ILLER.items():
        if bolge_id is not None and b_id != bolge_id:
            continue
        il_otoparklari = [o for o in liste if o["plaka"] == plaka]
        sonuc.append({
            "plaka": plaka,
            "ad": ad,
            "bolge_id": b_id,
            "bolge": BOLGELER[b_id],
            "veri_kaynagi": "api" if plaka in api else "simulasyon",
            "otopark_sayisi": len(il_otoparklari),
            "toplam_kapasite": sum(o["kapasite"] for o in il_otoparklari),
        })
    return sonuc


@app.get("/api/sehirler/{plaka}")
def sehir_getir(plaka: int):
    if plaka not in ILLER:
        raise HTTPException(status_code=404, detail="Böyle bir il yok")
    return next(s for s in sehirleri_getir() if s["plaka"] == plaka)


@app.get("/api/otoparklar")
def otoparklari_getir(plaka: int | None = None, bolge_id: int | None = None, profil: str | None = None):
    return otoparklar(plaka=plaka, bolge_id=bolge_id, profil=profil)


@app.get("/api/otoparklar/{otopark_id}")
def otopark_getir(otopark_id: int):
    sonuc = otoparklar(otopark_id=otopark_id)
    if not sonuc:
        raise HTTPException(status_code=404, detail="Otopark bulunamadı")
    return sonuc[0]


# Site (frontend klasörü) ana adreste sunulur: http://127.0.0.1:8000
# API endpoint'leri yukarıda tanımlandığı için /api/... istekleri buraya düşmez.
SITE = Path(__file__).resolve().parent.parent / "frontend"
SURUMLU = ("css/style.css", "js/dil.js", "js/app.js")


@app.get("/", include_in_schema=False)
@app.get("/index.html", include_in_schema=False)
def ana_sayfa():
    """index.html'deki CSS/JS adreslerine dosyanın değişme zamanı eklenir (ör. js/app.js?v=1765800000).
    Dosya değişince adres de değişir; tarayıcı eski kopyayı önbellekten kullanamaz. (Bir dosya yeni,
    diğeri eski gelince sayfada "dahaFazla" gibi çevrilmemiş anahtarlar görünüyordu.)"""
    html = (SITE / "index.html").read_text(encoding="utf-8")
    for dosya in SURUMLU:
        html = html.replace(f'"{dosya}"', f'"{dosya}?v={int((SITE / dosya).stat().st_mtime)}"')
    return HTMLResponse(html, headers={"Cache-Control": "no-cache"})


class Site(StaticFiles):
    """Tarayıcı CSS/JS'i her açılışta sunucuya sorar (değişmediyse 304 döner, yeniden indirilmez).
    Yoksa site güncellendiğinde eski dosyalar önbellekten gelip sayfa bozuk görünebiliyor."""

    async def get_response(self, path, scope):
        cevap = await super().get_response(path, scope)
        cevap.headers["Cache-Control"] = "no-cache"
        return cevap


app.mount("/", Site(directory=SITE, html=True), name="site")
