from datetime import datetime, timedelta, timezone
from pathlib import Path

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles

from veri import API_ILLERI, BOLGELER, ILLER, otoparklari_yukle

app = FastAPI(
    title="Otopark Bilgi Sistemi",
    description="Türkiye geneli otopark doluluk bilgi sistemi API'si",
    version="0.1.0",
)

# Frontend farklı bir adresten (ör. Live Server) istek atabilsin diye
app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["GET"], allow_headers=["*"])

OTOPARKLAR = otoparklari_yukle()


def doluluk_orani(otopark):
    if otopark["dolu_sayisi"] is None:
        return None
    return round(otopark["dolu_sayisi"] / otopark["kapasite"] * 100, 1)


# Türkiye 2016'dan beri yaz/kış saati uygulamıyor, her zaman UTC+3
TURKIYE_SAATI = timezone(timedelta(hours=3))


def acik_mi(saatler, simdi=None):
    simdi = simdi or datetime.now(TURKIYE_SAATI)
    if simdi.weekday() >= 5 and not saatler["hafta_sonu_acik"]:
        return False
    if saatler["yirmi_dort_saat"]:
        return True
    saat = simdi.strftime("%H:%M")
    if saatler["acilis"] <= saatler["kapanis"]:
        return saatler["acilis"] <= saat < saatler["kapanis"]
    return saat >= saatler["acilis"] or saat < saatler["kapanis"]  # gece yarısını geçen saatler (ör. 18:00–02:00)


def otopark_cikti(otopark):
    return {**otopark, "doluluk_orani": doluluk_orani(otopark), "acik_mi": acik_mi(otopark["calisma_saatleri"])}


@app.get("/api/bolgeler")
def bolgeleri_getir():
    sonuc = []
    for bolge_id, ad in BOLGELER.items():
        il_sayisi = sum(1 for _, b in ILLER.values() if b == bolge_id)
        otopark_sayisi = sum(1 for o in OTOPARKLAR if ILLER[o["plaka"]][1] == bolge_id)
        sonuc.append({"id": bolge_id, "ad": ad, "il_sayisi": il_sayisi, "otopark_sayisi": otopark_sayisi})
    return sonuc


@app.get("/api/sehirler")
def sehirleri_getir(bolge_id: int | None = None):
    sonuc = []
    for plaka, (ad, b_id) in ILLER.items():
        if bolge_id is not None and b_id != bolge_id:
            continue
        il_otoparklari = [o for o in OTOPARKLAR if o["plaka"] == plaka]
        sonuc.append({
            "plaka": plaka,
            "ad": ad,
            "bolge_id": b_id,
            "bolge": BOLGELER[b_id],
            "veri_kaynagi": "api" if plaka in API_ILLERI else "simulasyon",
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
    sonuc = OTOPARKLAR
    if plaka is not None:
        sonuc = [o for o in sonuc if o["plaka"] == plaka]
    if bolge_id is not None:
        sonuc = [o for o in sonuc if ILLER[o["plaka"]][1] == bolge_id]
    if profil is not None:
        sonuc = [o for o in sonuc if o["profil"] == profil]
    return [otopark_cikti(o) for o in sonuc]


@app.get("/api/otoparklar/{otopark_id}")
def otopark_getir(otopark_id: int):
    for o in OTOPARKLAR:
        if o["id"] == otopark_id:
            return otopark_cikti(o)
    raise HTTPException(status_code=404, detail="Otopark bulunamadı")


# Site (frontend klasörü) ana adreste sunulur: http://127.0.0.1:8000
# API endpoint'leri yukarıda tanımlandığı için /api/... istekleri buraya düşmez.
app.mount("/", StaticFiles(directory=Path(__file__).resolve().parent.parent / "frontend", html=True), name="site")
