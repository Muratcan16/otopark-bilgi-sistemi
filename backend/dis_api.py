"""Belediye API'lerinden gerçek (canlı) otopark verisi çeker ve veritabanına yazar.

- İstanbul: İSPARK  → https://api.ibb.gov.tr/ispark/Park (233 otopark, anahtar istemez)
            Fiyat ve adres için otopark başına ParkDetay?id=... (günde bir kez çekilir)
- İzmir:    İZUM    → https://openapi.izmir.bel.tr/api/ibb/izum/otoparklar (sensörlü 7 otopark)

Her otopark veritabanındaki api_otopark_guncelle() fonksiyonuyla yazılır: yoksa eklenir, varsa doluluğu
güncellenir (doluluk farkı araç hareketi olarak kaydedilir, böylece eğilim/geçmiş/tahmin de çalışır).
Çalışma saati, ücretsiz dakika, tarife, adres ve "geçici kapalı" bilgisi de gönderilir.
main.py bunu birkaç dakikada bir arka planda çalıştırır.
"""
import json
import re
import time
import urllib.request
from datetime import datetime, timedelta, timezone

import veri

TURKIYE_SAATI = timezone(timedelta(hours=3))

ISPARK_URL = "https://api.ibb.gov.tr/ispark/Park"
ISPARK_DETAY_URL = "https://api.ibb.gov.tr/ispark/ParkDetay?id={}"
IZMIR_URL = "https://openapi.izmir.bel.tr/api/ibb/izum/otoparklar"

ISPARK_TUR = {"KAPALI OTOPARK": "kapali", "AÇIK OTOPARK": "acik", "YOL ÜSTÜ": "yol_ustu"}

# İzmir API'sindeki adlar özensiz ("08 Vasif Cinar Yol Kenarı Otopark"); İZELMAN'ın resmi listesindeki
# adlar ve ilçeler kullanılır. Bu 7 otopark İZELMAN listesinde de var; ege.csv'ye bu yüzden konmadı.
# Tarife: İZELMAN 2026 ücret tablosu (açık veri). Bostanlı Katlı tabloda "Bostanlı Migros Katlı" adıyla geçiyor.
# Yol kenarı otoparkların tarifesi tabloda yok: ege.csv'deki diğer 45 İzmir yol kenarı otoparkı gibi tahmini
# tarife verilir (sitede "tahmini" yazar). (1 saat, 2 saat, 4 saat, günlük, aylık abonman)
IZMIR_YOL_KENARI_TAHMINI = (80, 110, 170, 250, 2500)
IZMIR_TAHMINI_TARIFE = {"NEDAP-TR-IZM-008", "NEDAP-TR-IZM-014", "NEDAP-TR-IZM-031"}
IZMIR_OTOPARKLAR = {
    "NEDAP-TR-IZM-008": ("Vasıfçınar Bulvarı Yol Kenarı Otoparkı", "Konak", "yol_ustu", IZMIR_YOL_KENARI_TAHMINI),
    "NEDAP-TR-IZM-014": ("Plevne Bulvarı Yol Kenarı Otoparkı", "Konak", "yol_ustu", IZMIR_YOL_KENARI_TAHMINI),
    "NEDAP-TR-IZM-031": ("Şair Eşref Bulvarı Yol Kenarı Otoparkı", "Konak", "yol_ustu", IZMIR_YOL_KENARI_TAHMINI),
    "NEDAP-TR-IZM-034": ("Sabancı Kültür Merkezi Otoparkı", "Konak", "acik", None),
    "CPS-TR-IZM-N2-01": ("Bostanlı Katlı Otoparkı", "Karşıyaka", "kapali", (40, 40, 50, 80, 1250)),
    "CPS-TR-IZM-M1-01": ("Konak Katlı Otoparkı", "Konak", "kapali", (60, 60, 70, 120, 3000)),
}

# API'den alınmayan otoparklar: belediye bunları yayınlamayı bıraktı (Hatay Pazar Yeri, 15.12.2026).
# Diğer iller gibi ege.csv'de ve simülasyonla çalışırlar; API yeniden yayınlarsa iki kez eklenmesin diye atlanır.
IZMIR_ATLA = {"CPS-TR-IZM-B2-01"}

# API adres vermiyor; İZELMAN listesindeki adresler
IZMIR_ADRESLER = {
    "NEDAP-TR-IZM-008": "Kültür Mahallesi, Vasıf Çınar Bulvarı (1379 Sokak ile Cumhuriyet Bulvarı arası), Konak/İzmir",
    "NEDAP-TR-IZM-014": "Kültür Mahallesi, Plevne Bulvarı (Lozan Meydanı ile Dr. Mustafa Enver Bey Caddesi arası), Konak/İzmir",
    "NEDAP-TR-IZM-031": "Kültür Mahallesi, Şair Eşref Bulvarı (Ali Çetinkaya Bulvarı ile Vahap Özaltay Meydanı arası), Konak/İzmir",
    "NEDAP-TR-IZM-034": "Yeşiltepe Mahallesi, Mustafa Kemal Sahil Bulvarı No: 25, Konak/İzmir",
    "CPS-TR-IZM-N2-01": "Bostanlı Mahallesi, Şehitler Bulvarı No:28/2, Karşıyaka/İzmir",
    "CPS-TR-IZM-M1-01": "Konak Mahallesi, Milli Kütüphane Caddesi No:41, Konak/İzmir",
}

ISPARK_DETAY_SURESI = timedelta(hours=24)   # fiyat/adres nadiren değişir
_ispark_detay = {}                          # parkID -> {"adres", "tarife", "abonman"}
_ispark_detay_zamani = None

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


SAAT = re.compile(r"(\d{1,2})[:.](\d{2})\s*[-–]\s*(\d{1,2})[:.](\d{2})")


def saat_aralik(metin):
    """'08:00-20:00' / '07:00 – 22:00' / '24 Saat' -> ('08:00', '20:00'); anlaşılamazsa (None, None).
    Kapanış 00:00 ise gece yarısı demektir: 24:00 yazılır."""
    if not metin or "24" in metin and "saat" in metin.lower():
        return ("00:00", "24:00") if metin else (None, None)
    m = SAAT.search(metin)
    if not m:
        return None, None
    a1, a2, k1, k2 = (int(x) for x in m.groups())
    if a1 > 23 or k1 > 24 or a2 > 59 or k2 > 59:
        return None, None
    acilis, kapanis = f"{a1:02d}:{a2:02d}", f"{k1:02d}:{k2:02d}"
    if kapanis == "00:00":
        kapanis = "24:00"
    return acilis, kapanis


# Hal otoparklarında tarife araç türüne göre: "0-3 Saat Otomobil : 70,00;0-3 Saat Kamyon : 120,00;..."
TICARI_ARAC = re.compile(r"kamyon|t[ıi]r\b|minib[üu]s|midib[üu]s|otob[üu]s|jeep|ticari", re.I)


def ispark_tarife(metin, abonman):
    """'0-1 Saat : 110,00;1-2 Saat : 140,00;2-4 Saat : 170,00;...;Tam Gün : 370,00'
    -> (1 saat, 2 saat, 4 saat, günlük, abonman) ya da None.
    Tarifede otomobil fiyatı ayrıca yazıyorsa sadece o kullanılır (kamyon, tır vb. atlanır).
    Sadece ticari araç fiyatı olan otoparkta (Gürpınar Balık Hali) otomobil fiyatı yok: None."""
    if not metin:
        return None
    otomobil_var = re.search(r"otomobil", metin, re.I) is not None
    kademeler, gunluk = [], None
    for parca in metin.split(";"):
        if ":" not in parca:
            continue
        ad, ucret = parca.rsplit(":", 1)
        if otomobil_var and TICARI_ARAC.search(ad):
            continue
        try:
            ucret = round(float(ucret.strip().replace(".", "").replace(",", ".")))
        except ValueError:
            continue
        m = re.search(r"(\d+)\s*-\s*(\d+)\s*saat", ad, re.I)
        if m:
            kademeler.append((int(m.group(2)), ucret))
        elif re.search(r"tam\s*g[üu]n|24\s*saat|g[üu]nl[üu]k", ad, re.I):
            gunluk = ucret
    if not kademeler:
        # Tek fiyatlı otopark ("Tam Gün : 200,00"): kaç saat kalınırsa kalınsın aynı ücret
        return (gunluk, gunluk, gunluk, gunluk, int(abonman or 0)) if gunluk is not None else None
    kademeler.sort()

    def saate_kadar(saat):  # bu süreyi kapsayan ilk kademe
        return next((u for ust, u in kademeler if ust >= saat), kademeler[-1][1])

    gunluk = gunluk or kademeler[-1][1]
    return (saate_kadar(1), saate_kadar(2), saate_kadar(4), gunluk, int(abonman or 0))


def ispark_detaylari_guncelle(park_idleri):
    """Fiyat ve adres: otopark başına bir istek. Günde bir kez; hata alan otopark atlanır."""
    global _ispark_detay_zamani
    if _ispark_detay_zamani and datetime.now(TURKIYE_SAATI) - _ispark_detay_zamani < ISPARK_DETAY_SURESI:
        return
    for pid in park_idleri:
        try:
            d = _json_getir(ISPARK_DETAY_URL.format(pid), 20)
            d = d[0] if isinstance(d, list) and d else d
            _ispark_detay[pid] = {
                "adres": _baslik(d.get("address")) or None,
                "tarife": ispark_tarife(d.get("tariff"), d.get("monthlyFee")),
            }
        except Exception:
            pass
        time.sleep(0.05)   # İBB sunucusunu yormamak için
    _ispark_detay_zamani = datetime.now(TURKIYE_SAATI)


def ispark_otoparklari():
    liste = _json_getir(ISPARK_URL, 30)
    ispark_detaylari_guncelle([p["parkID"] for p in liste])
    sonuc = []
    for p in liste:
        kapasite, bos = p.get("capacity"), p.get("emptyCapacity")
        if not kapasite or bos is None:
            continue
        acilis, kapanis = saat_aralik(p.get("workHours"))
        detay = _ispark_detay.get(p["parkID"], {})
        sonuc.append({
            "dis_id": str(p["parkID"]), "plaka": 34, "ad": p["parkName"].strip(),
            "enlem": float(p["lat"]), "boylam": float(p["lng"]),
            "kapasite": int(kapasite), "dolu": int(kapasite) - int(bos),
            "ilce": _baslik(p.get("district")), "tur": ISPARK_TUR.get(p.get("parkType")),
            "adres": detay.get("adres"), "acilis": acilis, "kapanis": kapanis,
            "ucretsiz_dakika": p.get("freeTime"), "tarife": detay.get("tarife"),
            "gecici_kapali": p.get("isOpen") == 0,
        })
    return sonuc


def izmir_otoparklari():
    sonuc = []
    for p in _json_getir(IZMIR_URL, 90):  # bu API yavaş, bazen 30 sn'den uzun sürüyor
        if p.get("ufid") in IZMIR_ATLA:
            continue
        toplam = (p.get("occupancy") or {}).get("total") or {}
        bos, dolu = toplam.get("free"), toplam.get("occupied")
        if bos is None or dolu is None:
            continue
        ad, ilce, tur, tarife = IZMIR_OTOPARKLAR.get(p["ufid"], (
            re.sub(r"^\d+\s+", "", p["name"]).strip(), None,
            "yol_ustu" if p.get("type") == "OnStreet" else "kapali", None))
        if p.get("isPaid") is False:
            tarife = (0, 0, 0, 0, 0)
        # openingHours: {"monday": "07:00 – 22:00", ...}; katlılarda "–" (24 saat açık)
        saat = (p.get("openingHours") or {}).get("monday")
        acilis, kapanis = saat_aralik(saat) if saat and SAAT.search(saat) else (("00:00", "24:00") if saat else (None, None))
        sonuc.append({
            "dis_id": p["ufid"], "plaka": 35, "ad": ad, "enlem": float(p["lat"]), "boylam": float(p["lng"]),
            "kapasite": int(bos) + int(dolu), "dolu": int(dolu), "ilce": ilce, "tur": tur,
            "adres": (p.get("address") or "").strip() or IZMIR_ADRESLER.get(p["ufid"]), "acilis": acilis, "kapanis": kapanis,
            "ucretsiz_dakika": None, "tarife": tarife, "gecici_kapali": p.get("status") != "Opened",
            "tarife_kaynagi": "tahmini" if p["ufid"] in IZMIR_TAHMINI_TARIFE and p.get("isPaid") is not False else "gercek",
        })
    return sonuc


KAYNAKLAR = {"ispark": ispark_otoparklari, "izmir": izmir_otoparklari}

GUNCELLE_SQL = """
SELECT api_otopark_guncelle(
    p_kaynak := %(kaynak)s, p_dis_id := %(dis_id)s, p_sehir_id := %(plaka)s, p_ad := %(ad)s,
    p_enlem := %(enlem)s, p_boylam := %(boylam)s, p_kapasite := %(kapasite)s, p_dolu_sayisi := %(dolu)s,
    p_ilce := %(ilce)s, p_tur := %(tur)s, p_zaman := %(zaman)s,
    p_adres := %(adres)s, p_acilis_saati := %(acilis)s, p_kapanis_saati := %(kapanis)s,
    p_ucretsiz_dakika := %(ucretsiz_dakika)s,
    p_ucret_1saat := %(u1)s, p_ucret_2saat := %(u2)s, p_ucret_4saat := %(u4)s,
    p_ucret_gunluk := %(ug)s, p_abonman_aylik := %(ua)s, p_tarife_kaynagi := %(tarife_kaynagi)s,
    p_gecici_kapali := %(gecici_kapali)s
) AS id
"""


def guncelle(kaynak):
    """Bir kaynağın verisini çekip veritabanına yazar. Hata olursa diğer kaynağı etkilemez."""
    baslangic = datetime.now(TURKIYE_SAATI)
    try:
        otoparklar = KAYNAKLAR[kaynak]()
        # Aynı turdaki bütün otoparklar aynı zamanla yazılır (5 dakikalık hareket kaydı gibi)
        zaman = baslangic.replace(second=0, microsecond=0)
        yazilan = 0
        with veri.baglan() as c:
            for o in otoparklar:
                t = o["tarife"]
                degerler = {**o, "kaynak": kaynak, "zaman": zaman,
                            "u1": t[0] if t else None, "u2": t[1] if t else None, "u4": t[2] if t else None,
                            "ug": t[3] if t else None, "ua": t[4] if t else None,
                            "tarife_kaynagi": o.get("tarife_kaynagi", "gercek") if t else None}
                yazilan += c.execute(GUNCELLE_SQL, degerler).fetchone()["id"] is not None
        SON_DURUM[kaynak] = {"zaman": baslangic.isoformat(timespec="seconds"), "basarili": True,
                             "otopark": yazilan, "sure_sn": round((datetime.now(TURKIYE_SAATI) - baslangic).total_seconds(), 1)}
    except Exception as hata:
        SON_DURUM[kaynak] = {"zaman": baslangic.isoformat(timespec="seconds"), "basarili": False,
                             "hata": f"{type(hata).__name__}: {hata}"[:300]}
    return SON_DURUM[kaynak]


def hepsini_guncelle():
    return {k: guncelle(k) for k in KAYNAKLAR}
