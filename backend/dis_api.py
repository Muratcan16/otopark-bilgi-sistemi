"""Belediye API'lerinden gerçek (canlı) otopark verisi çeker ve veritabanına yazar.

- İstanbul: İSPARK  → https://api.ibb.gov.tr/ispark/Park (233 otopark, anahtar istemez)
- İzmir:    İZUM    → https://openapi.izmir.bel.tr/api/ibb/izum/otoparklar (sensörlü 7 otopark)

Her otopark veritabanındaki api_otopark_guncelle() fonksiyonuyla yazılır: yoksa eklenir, varsa doluluğu
güncellenir (doluluk farkı araç hareketi olarak kaydedilir, böylece eğilim/geçmiş/tahmin de çalışır).
main.py bunu birkaç dakikada bir arka planda çalıştırır.
"""
import json
import re
import urllib.request
from datetime import datetime, timedelta, timezone

import veri

TURKIYE_SAATI = timezone(timedelta(hours=3))

ISPARK_URL = "https://api.ibb.gov.tr/ispark/Park"
IZMIR_URL = "https://openapi.izmir.bel.tr/api/ibb/izum/otoparklar"

ISPARK_TUR = {"KAPALI OTOPARK": "kapali", "AÇIK OTOPARK": "acik", "YOL ÜSTÜ": "yol_ustu"}

# İzmir API'sindeki adlar özensiz ("08 Vasif Cinar Yol Kenarı Otopark"); İZELMAN'ın resmi listesindeki
# adlar ve ilçeler kullanılır. Bu 7 otopark İZELMAN listesinde de var; ege.csv'ye bu yüzden konmadı.
# Çalışma saatleri şimdilik veritabanına yazılamıyor (api_otopark_guncelle saat almıyor), ileride için burada.
IZMIR_OTOPARKLAR = {
    "NEDAP-TR-IZM-008": ("Vasıfçınar Bulvarı Yol Kenarı Otoparkı", "Konak", "yol_ustu", "07:00-22:00"),
    "NEDAP-TR-IZM-014": ("Plevne Bulvarı Yol Kenarı Otoparkı", "Konak", "yol_ustu", "07:00-22:00"),
    "NEDAP-TR-IZM-031": ("Şair Eşref Bulvarı Yol Kenarı Otoparkı", "Konak", "yol_ustu", "07:00-21:00"),
    "NEDAP-TR-IZM-034": ("Sabancı Kültür Merkezi Otoparkı", "Konak", "acik", "07:00-21:00"),
    "CPS-TR-IZM-N2-01": ("Bostanlı Katlı Otoparkı", "Karşıyaka", "kapali", "00:00-24:00"),
    "CPS-TR-IZM-B2-01": ("Hatay Pazar Yeri Katlı Otoparkı", "Konak", "kapali", "00:00-24:00"),
    "CPS-TR-IZM-M1-01": ("Konak Katlı Otoparkı", "Konak", "kapali", "00:00-24:00"),
}

# Son çalışmanın özeti (/api/durum gösterir)
SON_DURUM = {}


def _json_getir(url, zaman_asimi):
    istek = urllib.request.Request(url, headers={"User-Agent": "otopark-bilgi-sistemi (ders projesi)"})
    with urllib.request.urlopen(istek, timeout=zaman_asimi) as yanit:
        return json.load(yanit)


def _baslik(metin):
    """'ÜMRANİYE' -> 'Ümraniye' (Türkçe i/İ kurallarıyla)"""
    def kelime(k):
        k = k.replace("I", "ı").replace("İ", "i").lower()
        return k[:1].replace("i", "İ").replace("ı", "I").upper() + k[1:] if k[:1] in "iı" else k[:1].upper() + k[1:]
    return " ".join(kelime(k) for k in (metin or "").split())


def ispark_otoparklari():
    """(dis_id, plaka, ad, enlem, boylam, kapasite, dolu, ilce, tur) listesi"""
    sonuc = []
    for p in _json_getir(ISPARK_URL, 30):
        kapasite, bos = p.get("capacity"), p.get("emptyCapacity")
        if not kapasite or bos is None:
            continue
        sonuc.append((str(p["parkID"]), 34, p["parkName"].strip(), float(p["lat"]), float(p["lng"]),
                      int(kapasite), int(kapasite) - int(bos), _baslik(p.get("district")),
                      ISPARK_TUR.get(p.get("parkType"))))
    return sonuc


def izmir_otoparklari():
    sonuc = []
    for p in _json_getir(IZMIR_URL, 90):  # bu API yavaş, bazen 30 sn'den uzun sürüyor
        toplam = (p.get("occupancy") or {}).get("total") or {}
        bos, dolu = toplam.get("free"), toplam.get("occupied")
        if bos is None or dolu is None:
            continue
        ad, ilce, tur, _saat = IZMIR_OTOPARKLAR.get(p["ufid"], (
            re.sub(r"^\d+\s+", "", p["name"]).strip(), None,
            "yol_ustu" if p.get("type") == "OnStreet" else "kapali", None))
        sonuc.append((p["ufid"], 35, ad, float(p["lat"]), float(p["lng"]), int(bos) + int(dolu), int(dolu), ilce, tur))
    return sonuc


KAYNAKLAR = {"ispark": ispark_otoparklari, "izmir": izmir_otoparklari}


def guncelle(kaynak):
    """Bir kaynağın verisini çekip veritabanına yazar. Hata olursa diğer kaynağı etkilemez."""
    baslangic = datetime.now(TURKIYE_SAATI)
    try:
        otoparklar = KAYNAKLAR[kaynak]()
        # Aynı turdaki bütün otoparklar aynı zamanla yazılır (5 dakikalık hareket kaydı gibi)
        zaman = baslangic.replace(second=0, microsecond=0)
        yazilan = 0
        with veri.baglan() as c:
            for dis_id, plaka, ad, enlem, boylam, kapasite, dolu, ilce, tur in otoparklar:
                r = c.execute(
                    "SELECT api_otopark_guncelle(%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s) AS id",
                    (kaynak, dis_id, plaka, ad, enlem, boylam, kapasite, dolu, ilce, tur, zaman),
                ).fetchone()
                yazilan += r["id"] is not None
        SON_DURUM[kaynak] = {"zaman": baslangic.isoformat(timespec="seconds"), "basarili": True,
                             "otopark": yazilan, "sure_sn": round((datetime.now(TURKIYE_SAATI) - baslangic).total_seconds(), 1)}
    except Exception as hata:
        SON_DURUM[kaynak] = {"zaman": baslangic.isoformat(timespec="seconds"), "basarili": False,
                             "hata": f"{type(hata).__name__}: {hata}"[:300]}
    return SON_DURUM[kaynak]


def hepsini_guncelle():
    return {k: guncelle(k) for k in KAYNAKLAR}
