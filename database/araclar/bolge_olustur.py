"""Bölge otopark listesini (database/seed/<bolge>.csv) OpenStreetMap'ten oluşturur.

Çalıştırma (proje ana klasöründe, VS Code terminalinde):
    python database/araclar/bolge_olustur.py karadeniz
    python database/araclar/bolge_olustur.py ic_anadolu
    python database/araclar/bolge_olustur.py guneydogu

- Sadece Python'un kendi kütüphanelerini kullanır, pip ile kurulum gerekmez.
- İnternet gerekir (overpass-api.de ve nominatim.openstreetmap.org).
- Bir bölge 3-6 dakika sürer (adres sorguları saniyede 1 ile sınırlı).
  Yarıda kesilirse tekrar çalıştırın: çekilen veriler önbellekte durur.
- Kurallar docs/veri-uretim-rehberi.md dosyasındakilerle aynıdır:
  konumlar gerçek (OSM), kapasite ve fiyatlar tahmini, saatler profile göre.
"""
import csv
import hashlib
import json
import math
import re
import sys
import tempfile
import time
import urllib.parse
import urllib.request
from pathlib import Path

# ---------------------------------------------------------------------------
# Ayarlar
# ---------------------------------------------------------------------------
SEED_KLASORU = Path(__file__).resolve().parent.parent / "seed"
ONBELLEK = Path(tempfile.gettempdir()) / "otopark_osm_onbellek"
USER_AGENT = "otopark-bilgi-sistemi-ders-projesi/1.0 (github.com/Muratcan16/otopark-bilgi-sistemi)"
OVERPASS_ADRESLERI = [
    "https://overpass-api.de/api/interpreter",
    "https://overpass.private.coffee/api/interpreter",
]
# Overpass yanıt vermezse kullanılan yedek yol: Nominatim'de isimle arama ("Devlet Hastanesi Trabzon" gibi)
NOMINATIM_ARAMALARI = [
    "Devlet Hastanesi", "Eğitim ve Araştırma Hastanesi", "Şehir Hastanesi", "Üniversitesi",
    "Otogar", "Otobüs Terminali", "Havalimanı", "Belediyesi", "Adliye", "Adalet Sarayı",
    "Katlı Otopark", "Belediye Otoparkı",
]

# Her bölge: çıktı dosyası ve iller.
# plaka: (il adı, büyüklük, il merkezinin yaklaşık koordinatı)
# büyüklük: "buyuk" = büyükşehir (10-15 otopark), "orta" (5-8), "kucuk" (3-4)
BOLGELER = {
    "karadeniz": {
        5: ("Amasya", "orta", (40.6530, 35.8330)),
        8: ("Artvin", "kucuk", (41.1830, 41.8190)),
        14: ("Bolu", "orta", (40.7350, 31.6060)),
        19: ("Çorum", "orta", (40.5500, 34.9550)),
        28: ("Giresun", "orta", (40.9130, 38.3900)),
        29: ("Gümüşhane", "kucuk", (40.4600, 39.4810)),
        37: ("Kastamonu", "orta", (41.3760, 33.7760)),
        52: ("Ordu", "buyuk", (40.9840, 37.8790)),
        53: ("Rize", "orta", (41.0250, 40.5170)),
        55: ("Samsun", "buyuk", (41.2870, 36.3300)),
        57: ("Sinop", "kucuk", (42.0260, 35.1510)),
        60: ("Tokat", "orta", (40.3140, 36.5540)),
        61: ("Trabzon", "buyuk", (41.0050, 39.7200)),
        67: ("Zonguldak", "orta", (41.4560, 31.7900)),
        69: ("Bayburt", "kucuk", (40.2550, 40.2240)),
        74: ("Bartın", "kucuk", (41.6350, 32.3370)),
        78: ("Karabük", "orta", (41.2040, 32.6270)),
        81: ("Düzce", "orta", (40.8400, 31.1600)),
    },
    "ic_anadolu": {
        6: ("Ankara", "buyuk", (39.9250, 32.8370)),
        18: ("Çankırı", "kucuk", (40.6010, 33.6130)),
        26: ("Eskişehir", "buyuk", (39.7760, 30.5200)),
        38: ("Kayseri", "buyuk", (38.7220, 35.4870)),
        40: ("Kırşehir", "kucuk", (39.1460, 34.1600)),
        42: ("Konya", "buyuk", (37.8710, 32.4850)),
        50: ("Nevşehir", "orta", (38.6250, 34.7120)),
        51: ("Niğde", "orta", (37.9660, 34.6790)),
        58: ("Sivas", "orta", (39.7500, 37.0150)),
        66: ("Yozgat", "orta", (39.8200, 34.8080)),
        68: ("Aksaray", "orta", (38.3700, 34.0300)),
        70: ("Karaman", "kucuk", (37.1810, 33.2150)),
        71: ("Kırıkkale", "orta", (39.8460, 33.5150)),
    },
    "guneydogu": {
        2: ("Adıyaman", "orta", (37.7640, 38.2770)),
        21: ("Diyarbakır", "buyuk", (37.9140, 40.2300)),
        # Gaziantep: API'si bozuk olduğu için şimdilik listeye eklendi (README). İstenmezse bu satırı silin.
        27: ("Gaziantep", "buyuk", (37.0660, 37.3830)),
        47: ("Mardin", "buyuk", (37.3130, 40.7350)),
        56: ("Siirt", "kucuk", (37.9330, 41.9400)),
        63: ("Şanlıurfa", "buyuk", (37.1590, 38.7960)),
        72: ("Batman", "orta", (37.8810, 41.1350)),
        73: ("Şırnak", "kucuk", (37.5180, 42.4540)),
        79: ("Kilis", "kucuk", (36.7180, 37.1210)),
    },
}
ILLER = {plaka: il for iller in BOLGELER.values() for plaka, il in iller.items()}

HEDEF_SAYI = {"buyuk": 12, "orta": 6, "kucuk": 4}
OZEL_HEDEF = {6: 15}  # Ankara daha büyük
FIYAT_CARPANI = {"buyuk": 1.0, "orta": 0.7, "kucuk": 0.5}

# Büyükşehirlerde il merkezi sayılan ilçeler (bunların dışındaki devlet hastaneleri ücretsiz)
MERKEZ_ILCELER = {
    6: {"Çankaya", "Keçiören", "Yenimahalle", "Mamak", "Altındağ", "Etimesgut", "Sincan", "Pursaklar", "Gölbaşı"},
    21: {"Bağlar", "Kayapınar", "Sur", "Yenişehir"},
    26: {"Odunpazarı", "Tepebaşı"},
    27: {"Şahinbey", "Şehitkamil"},
    38: {"Kocasinan", "Melikgazi", "Talas"},
    42: {"Selçuklu", "Meram", "Karatay"},
    47: {"Artuklu"},
    52: {"Altınordu"},
    55: {"İlkadım", "Atakum", "Canik", "Tekkeköy"},
    61: {"Ortahisar"},
    63: {"Haliliye", "Eyyübiye", "Karaköprü"},
}

# Rehberdeki büyükşehir taban fiyatları: 1 saat, 2 saat, 4 saat, günlük, abonman, ücretsiz dakika
TARIFE = {
    "belediye_otoparki": (80, 110, 170, 250, 2500, 15),
    "belediye_adliye": (50, 70, 100, 150, 1500, 30),
    "sehir_hastanesi": (35, 45, 60, 90, 1000, 30),
    "devlet_hastanesi": (30, 40, 50, 70, 800, 30),
    "universite": (20, 30, 40, 60, 500, 0),
    "otogar": (60, 80, 120, 200, 2000, 15),
    "havalimani": (80, 100, 150, 250, 3000, 15),
}

# Profil: (açılış, kapanış, hafta sonu)
SAATLER = {
    "hastane": ("00:00", "24:00", "acik"),
    "otogar_havalimani": ("00:00", "24:00", "acik"),
    "konut": ("00:00", "24:00", "acik"),
    "is_merkezi": ("08:00", "18:00", "kapali"),
    "universite": ("07:00", "22:00", "acik"),
    "carsi": ("07:00", "23:00", "acik"),
}

# Seçim sırası: her il için bu sırayla birer birer seçilir, böylece profiller karışık olur
SECIM_SIRASI = [
    "hastane", "carsi", "universite", "otogar", "havalimani", "is_merkezi",
    "hastane", "carsi", "is_merkezi", "hastane", "universite", "hastane",
    "otogar", "carsi", "hastane", "is_merkezi", "hastane", "carsi",
]
GRUP_SINIRI = {"havalimani": 1, "otogar": 2, "universite": 2}

SUTUNLAR = [
    "plaka", "ad", "ilce", "adres", "enlem", "boylam", "kapasite", "tur", "profil", "ucretsiz_dakika",
    "ucret_1saat", "ucret_2saat", "ucret_4saat", "ucret_gunluk", "abonman_aylik",
    "acilis_saati", "kapanis_saati", "hafta_sonu", "tarife_kaynagi",
]

# Kamu hastanesi isim kalıpları (özel hastaneleri dışarıda bırakmak için beyaz liste)
KAMU_HASTANE = re.compile(
    r"Devlet Hastanesi|Eğitim ve Araştırma|Şehir Hastanesi|Kadın Doğum|Kadın ve Çocuk|"
    r"Çocuk Hastalıkları|Fizik Tedavi|Göğüs Hastalıkları|Ruh Sağlığı|Üniversitesi.*Hastane|"
    r"Tıp Fakültesi|Entegre|İlçe Hastanesi", re.I)
OZEL = re.compile(
    r"\bÖzel\b|Medical|Medikal|Medicana|Lokman Hekim|Hospital\b|Poliklinik|Tıp Merkezi|Vakıf|"
    # Vakıf (özel) üniversiteler ve hastaneleri
    r"Avrasya|Başkent|Atılım|Çankaya Üniversitesi|TOBB|Ufuk|TED Üniversitesi|Ostim|Medipol|Ankara Bilim|"
    r"Yüksek İhtisas Üniversitesi|KTO|Karatay Üniversitesi|Gıda ve Tarım|Nuh Naci|Kalyoncu|SANKO|Bilkent Üniversitesi", re.I)
KARISIK_OTOPARK = re.compile(
    r"AVM|Hastane|Otel|Hotel|Migros|BİM|A101|Şok|Personel|Site|Apartman|Market|Cami|"
    r"Kebap|Restoran|Lokanta|Kafe|Cafe|City|Center|Outlet|Forum|Havaliman|Havaalan|Otogar|Terminal|"
    r"Jandarma|Askeri|Komutanlığı|Emniyet", re.I)


# ---------------------------------------------------------------------------
# Yardımcılar
# ---------------------------------------------------------------------------
def http_get_json(url, veri=None):
    istek = urllib.request.Request(url, data=veri, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(istek, timeout=200) as yanit:
        metin = yanit.read().decode("utf-8", errors="replace")
    try:
        return json.loads(metin)
    except ValueError:
        # Sunucu yoğunken JSON yerine hata sayfası döndürebilir
        raise RuntimeError("sunucu veri yerine hata sayfası döndürdü (yoğunluk)") from None


def onbellek_yaz(anahtar, veri):
    ONBELLEK.mkdir(exist_ok=True)
    dosya = ONBELLEK / (hashlib.md5(anahtar.encode()).hexdigest() + ".json")
    if not dosya.exists():
        dosya.write_text(json.dumps(veri, ensure_ascii=False), encoding="utf-8")


def onbellekli(anahtar, fonksiyon):
    ONBELLEK.mkdir(exist_ok=True)
    dosya = ONBELLEK / (hashlib.md5(anahtar.encode()).hexdigest() + ".json")
    if dosya.exists():
        return json.loads(dosya.read_text(encoding="utf-8"))
    sonuc = fonksiyon()
    dosya.write_text(json.dumps(sonuc, ensure_ascii=False), encoding="utf-8")
    return sonuc


def overpass(plaka):
    """İldeki kamu yerlerini getirir. Önce Overpass, o yanıt vermezse Nominatim araması."""
    try:
        sonuc = overpass_sorgula(plaka, f'area["ISO3166-2"="TR-{plaka:02d}"]["admin_level"="4"]->.il;')
        if not sonuc:  # il sınırı ISO koduyla bulunamazsa adıyla dene
            sonuc = overpass_sorgula(plaka, f'area["name"="{ILLER[plaka][0]}"]["admin_level"="4"]->.il;')
        return sonuc
    except RuntimeError:
        print("     Overpass yanıt vermedi, Nominatim aramasına geçiliyor (yaklaşık 15 sn)...", flush=True)
        return nominatim_ara(plaka)


def nominatim_ara(plaka):
    il = ILLER[plaka][0]

    def calistir():
        elemanlar = []
        for ifade in NOMINATIM_ARAMALARI:
            time.sleep(1.1)  # Nominatim kuralı: saniyede en fazla 1 istek
            url = ("https://nominatim.openstreetmap.org/search?format=jsonv2&countrycodes=tr&limit=40"
                   "&addressdetails=1&extratags=1&accept-language=tr&q="
                   + urllib.parse.quote(f"{ifade} {il}"))
            try:
                sonuclar = http_get_json(url)
            except Exception as hata:
                print(f"     Nominatim '{ifade}' araması başarısız: {hata}", flush=True)
                continue
            for r in sonuclar:
                adres = r.get("address") or {}
                # Sadece bu ilin içindeki sonuçlar (il kodu: TR-61 gibi)
                if adres.get("ISO3166-2-lvl4") != f"TR-{plaka:02d}" and adres.get("province") != il:
                    continue
                if not r.get("name"):
                    continue
                tags = dict(r.get("extratags") or {})
                tags[r.get("category", "")] = r.get("type", "")
                tags["name"] = r["name"]
                enlem, boylam = float(r["lat"]), float(r["lon"])
                elemanlar.append({"type": r.get("osm_type", "node"), "lat": enlem, "lon": boylam, "tags": tags})
                # Adres zaten elimizde: ters adres sorgusuna gerek kalmasın
                onbellek_yaz(f"adres-{enlem:.5f}-{boylam:.5f}", adres)
        if not elemanlar:
            raise RuntimeError("Nominatim'den de sonuç alınamadı")
        return elemanlar

    return onbellekli(f"nominatim-{plaka}", calistir)


def overpass_sorgula(plaka, alan):
    sorgu = f"""
[out:json][timeout:180];
{alan}
(
  nwr["amenity"~"^(hospital|university|college|bus_station|townhall|courthouse)$"]["name"](area.il);
  nwr["aeroway"="aerodrome"]["iata"](area.il);
  nwr["amenity"="parking"]["name"](area.il);
);
out center tags;
"""
    def calistir():
        son_hata = None
        for adres in OVERPASS_ADRESLERI:
            sunucu = adres.split("/")[2]
            for deneme in range(1):
                try:
                    sonuc = http_get_json(adres, urllib.parse.urlencode({"data": sorgu}).encode())["elements"]
                    time.sleep(3)  # sunucuyu yormamak için iller arasında kısa mola
                    return sonuc
                except Exception as hata:  # sunucu meşgul olabilir, bekleyip tekrar dene
                    son_hata = hata
                    bekleme = 15
                    print(f"     {sunucu} yanıt vermedi ({hata}); {bekleme} sn bekleniyor...", flush=True)
                    time.sleep(bekleme)
        raise RuntimeError(f"Overpass sunucularına ulaşılamadı: {son_hata}")
    return onbellekli(f"overpass-{plaka}-{alan}", calistir)


def adres_bul(enlem, boylam):
    def calistir():
        time.sleep(1.1)  # Nominatim kuralı: saniyede en fazla 1 istek
        url = ("https://nominatim.openstreetmap.org/reverse?format=jsonv2&zoom=18&addressdetails=1"
               f"&accept-language=tr&lat={enlem}&lon={boylam}")
        try:
            return http_get_json(url).get("address", {})
        except Exception:
            return {}
    return onbellekli(f"adres-{enlem:.5f}-{boylam:.5f}", calistir)


def mesafe_km(a, b):
    r = 6371
    p1, p2 = math.radians(a[0]), math.radians(b[0])
    dp, dl = p2 - p1, math.radians(b[1] - a[1])
    h = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * r * math.asin(math.sqrt(h))


def sabit_rastgele(metin, alt, ust, adim=10):
    """Aynı isim için her çalıştırmada aynı sayıyı verir."""
    x = int(hashlib.md5(metin.encode()).hexdigest(), 16) % 10_000 / 10_000
    return int(round((alt + (ust - alt) * x) / adim) * adim)


def yuvarla5(x):
    return int(x / 5 + 0.5) * 5


def duzgun_yaz(metin):
    """TAMAMI BÜYÜK HARFLE yazılmış metni Türkçe kurallarla düzeltir: 'ADLİYE SARAYI' -> 'Adliye Sarayı'."""
    if not metin or not metin.isupper():
        return metin
    kucuk = metin.replace("I", "ı").replace("İ", "i").lower()
    return " ".join(k if k == "ve" else ("İ" if k[0] == "i" else "I" if k[0] == "ı" else k[0].upper()) + k[1:]
                    for k in kucuk.split(" ") if k)


GENEL_KELIMELER = {"katlı", "kapalı", "açık", "otopark", "otoparkı", "otobüs", "terminal", "terminali", "otogar", "otogarı",
                   "adalet", "sarayı", "adliye", "adliyesi", "liman", "kadın", "doğum", "ve", "çocuk",
                   "hastalıkları", "hastanesi", "geçici", "mekanik", "belediye", "binası"}


def isme_yer_ekle(ad, il, ilce):
    """'Katlı Otopark' gibi yer adı içermeyen isimlerin başına il/ilçe adını ekler."""
    kelimeler = [k.casefold() for k in re.findall(r"\w+", ad)]
    if kelimeler and all(k in GENEL_KELIMELER for k in kelimeler):
        return f"{ilce if ilce != 'Merkez' else il} {ad}"
    return ad


def otopark_adi(ad):
    ad = duzgun_yaz(ad)
    ad = re.sub(r"\s+", " ", ad).strip()
    ad = re.sub(r"\bVe\b", "ve", ad)
    ad = re.sub(r"^(T\.?\s?C\.?)\s+", "", ad)  # "TC Trabzon Fatih Devlet Hastanesi" -> "Trabzon Fatih ..."
    if re.search(r"otopark", ad, re.I):
        return re.sub(r"\b(Otopark)$", "Otoparkı", ad, flags=re.I)
    return f"{ad} Otoparkı"


# ---------------------------------------------------------------------------
# OSM kayıtlarını sınıflandırma
# ---------------------------------------------------------------------------
def siniflandir(el):
    """(grup, profil, alt_tur) döner; uygun değilse None."""
    t = el.get("tags", {})
    ad = t.get("name", "")
    amenity = t.get("amenity")

    if t.get("aeroway") == "aerodrome" and (t.get("iata") or re.search(r"Havaliman|Havaalan", ad, re.I)):
        return ("havalimani", "otogar_havalimani", "havalimani")
    if amenity == "hospital":
        if OZEL.search(ad) or not KAMU_HASTANE.search(ad):
            return None
        if re.search(r"Şehir Hastanesi", ad, re.I):
            return ("hastane", "hastane", "sehir")
        if re.search(r"Eğitim ve Araştırma|Üniversitesi|Tıp Fakültesi", ad, re.I):
            return ("hastane", "hastane", "eah")
        return ("hastane", "hastane", "devlet")
    if amenity in ("university", "college"):  # bazı üniversiteler OSM'de "college" etiketli
        if OZEL.search(ad) or not re.search(r"Üniversitesi|Kampüs", ad, re.I):
            return None
        if re.search(r"Fakülte|Yüksekokul|Meslek|Enstitü|Rektörlük|Yurdu|Kütüphane", ad, re.I):
            return None
        return ("universite", "universite", "universite")
    if amenity == "bus_station":
        if re.search(r"Otogar|Terminal", ad, re.I) and not re.search(r"Dolmuş|Minibüs|Durak|Köy|Şehiriçi", ad, re.I):
            return ("otogar", "otogar_havalimani", "otogar")
        return None
    if amenity == "townhall":
        if re.search(r"Belediye", ad, re.I) and not re.search(r"Muhtar|Hizmet Binası Ek|Şantiye", ad, re.I):
            return ("is_merkezi", "is_merkezi", "belediye")
        return None
    if amenity == "courthouse":
        if re.search(r"Adliye|Adalet Sarayı", ad, re.I):
            return ("is_merkezi", "is_merkezi", "adliye")
        return None
    if amenity == "parking":
        if t.get("access") in ("private", "customers", "no", "permit") or KARISIK_OTOPARK.search(ad):
            return None
        if len(ad) < 12 or re.fullmatch(r"(Açık |Kapalı |Ücretli |Ücretsiz )?(Otopark|Otoparkı|Park Alanı|Parking)", ad, re.I):
            return None  # "Otopark" gibi isimsiz kayıtlar
        belediye = re.search(r"Belediye|Büyükşehir", t.get("operator", "") + " " + ad, re.I)
        if belediye or re.search(r"Katlı|Kent Otopark|Meydan|Otopark", ad, re.I):
            return ("carsi", "carsi", "belediye_otoparki")
    return None


def otopark_turu(el, alt_tur):
    t = el.get("tags", {})
    ad = t.get("name", "")
    if alt_tur == "sehir":
        return "kapali"
    if alt_tur == "belediye_otoparki":
        if t.get("parking") in ("multi-storey", "underground") or t.get("building") or re.search(r"Katlı|Kapalı", ad, re.I):
            return "kapali"
        if t.get("parking") in ("street_side", "lane", "on_street"):
            return "yol_ustu"
    return "acik"


def kapasite_hesapla(ad, alt_tur, tur, buyukluk):
    if alt_tur == "sehir":
        return sabit_rastgele(ad, 1200, 1800)
    if alt_tur == "eah":
        return sabit_rastgele(ad, 350, 700)
    if alt_tur == "devlet":
        return sabit_rastgele(ad, 150, 350) if buyukluk != "kucuk" else sabit_rastgele(ad, 100, 220)
    if alt_tur == "universite":
        return sabit_rastgele(ad, 400, 700)
    if alt_tur == "otogar":
        return {"buyuk": sabit_rastgele(ad, 150, 260), "orta": sabit_rastgele(ad, 100, 180),
                "kucuk": sabit_rastgele(ad, 80, 140)}[buyukluk]
    if alt_tur == "havalimani":
        return sabit_rastgele(ad, 700, 1400) if buyukluk == "buyuk" else sabit_rastgele(ad, 250, 600)
    if alt_tur in ("belediye", "adliye"):
        return sabit_rastgele(ad, 50, 140)
    if alt_tur == "belediye_otoparki":
        if tur == "kapali":
            return sabit_rastgele(ad, 200, 450)
        if tur == "yol_ustu":
            return sabit_rastgele(ad, 20, 80)
        return sabit_rastgele(ad, 60, 250)
    return 100


def tarife_hesapla(alt_tur, buyukluk, ucretsiz):
    if ucretsiz:
        return (0, 0, 0, 0, 0, 0)
    anahtar = {
        "sehir": "sehir_hastanesi", "eah": "devlet_hastanesi", "devlet": "devlet_hastanesi",
        "universite": "universite", "otogar": "otogar", "havalimani": "havalimani",
        "belediye": "belediye_adliye", "adliye": "belediye_adliye", "belediye_otoparki": "belediye_otoparki",
    }[alt_tur]
    *ucretler, dakika = TARIFE[anahtar]
    m = FIYAT_CARPANI[buyukluk]
    return tuple(max(5, yuvarla5(u * m)) for u in ucretler) + (dakika,)


def ilce_bul(adres, il, buyukluk):
    for anahtar in ("county", "town", "city_district", "district", "municipality", "city"):
        deger = (adres.get(anahtar) or "").strip()
        if re.search(r"Mahalle|Mah\.|Köyü", deger):
            continue  # bazı illerde mahalle adı ilçe alanında geliyor
        if deger and deger != il:
            deger = re.sub(r"\s*(İlçesi|Merkez)$", "", deger).strip() or "Merkez"
            if deger == il:
                return "Merkez"
            return deger
    return "Merkez"


def adres_metni(adres, ilce, il):
    # Önce "... Mahallesi" diye tam yazılmış değeri al (bazen town alanında geliyor)
    mahalle = next((adres[k] for k in ("quarter", "neighbourhood", "suburb", "town", "city_district")
                    if re.search(r"Mahalle", adres.get(k) or "")), "")
    mahalle = mahalle or next((adres[k] for k in ("quarter", "neighbourhood", "suburb", "village", "hamlet") if adres.get(k)), "")
    yol = duzgun_yaz(adres.get("road", ""))
    son = f"{adres['postcode']} {ilce}/{il}" if adres.get("postcode") else f"{ilce}/{il}"
    return ", ".join(p for p in (mahalle, yol, son) if p)


# ---------------------------------------------------------------------------
# Ana akış
# ---------------------------------------------------------------------------
def il_icin_sec(plaka):
    il, buyukluk, merkez = ILLER[plaka]
    gruplar = {}
    gorulen_adlar = set()
    for el in overpass(plaka):
        sinif = siniflandir(el)
        if not sinif:
            continue
        enlem = el.get("lat") or el.get("center", {}).get("lat")
        boylam = el.get("lon") or el.get("center", {}).get("lon")
        if enlem is None:
            continue
        grup, profil, alt_tur = sinif
        ad = otopark_adi(el["tags"]["name"])
        anahtar = ad.casefold()
        if anahtar in gorulen_adlar:
            continue
        gorulen_adlar.add(anahtar)
        onem = {"sehir": 3, "eah": 2, "havalimani": 2}.get(alt_tur, 1)
        if el["type"] != "node":  # alan olarak çizilmiş yerler genelde ana yerleşkedir
            onem += 0.5
        puan = onem - mesafe_km(merkez, (enlem, boylam)) / 40
        gruplar.setdefault(grup, []).append(
            {"el": el, "ad": ad, "profil": profil, "alt_tur": alt_tur, "enlem": enlem, "boylam": boylam, "puan": puan})

    for liste in gruplar.values():
        liste.sort(key=lambda a: -a["puan"])

    secilen, sayac = [], {}
    hedef = OZEL_HEDEF.get(plaka, HEDEF_SAYI[buyukluk])
    while len(secilen) < hedef and any(gruplar.values()):
        ilerledi = False
        for grup in SECIM_SIRASI:
            if len(secilen) >= hedef:
                break
            if not gruplar.get(grup) or sayac.get(grup, 0) >= GRUP_SINIRI.get(grup, 99):
                continue
            aday = gruplar[grup].pop(0)
            # Aynı yere çok yakın başka bir otopark seçildiyse atla (aynı türse 300 m, farklıysa 150 m)
            if any(mesafe_km((aday["enlem"], aday["boylam"]), (s["enlem"], s["boylam"]))
                   < (0.3 if s["profil"] == aday["profil"] else 0.15) for s in secilen):
                continue
            secilen.append(aday)
            sayac[grup] = sayac.get(grup, 0) + 1
            ilerledi = True
        if not ilerledi:
            break
    return secilen


def satir_olustur(plaka, aday):
    il, buyukluk, _ = ILLER[plaka]
    adres = adres_bul(aday["enlem"], aday["boylam"])
    ilce = ilce_bul(adres, il, buyukluk)
    alt_tur = aday["alt_tur"]
    tur = otopark_turu(aday["el"], alt_tur)

    # Rehber (diğer bölgelerle aynı yorum): büyükşehir dışında şehir hastaneleri hariç bütün kamu hastaneleri
    # ücretsiz; büyükşehirde merkez dışı ilçelerin devlet hastaneleri ücretsiz
    ucretsiz = ((alt_tur in ("devlet", "eah") and buyukluk != "buyuk")
                or (alt_tur == "devlet" and ilce not in MERKEZ_ILCELER.get(plaka, set())))
    u1, u2, u4, ug, ab, dakika = tarife_hesapla(alt_tur, buyukluk, ucretsiz)
    acilis, kapanis, hafta_sonu = SAATLER[aday["profil"]]
    gorunen_ilce = ilce if ilce not in MERKEZ_ILCELER.get(plaka, set()) else "Merkez"
    return {
        "plaka": plaka, "ad": isme_yer_ekle(aday["ad"], il, gorunen_ilce), "ilce": ilce, "adres": adres_metni(adres, ilce, il),
        "enlem": f"{aday['enlem']:.5f}", "boylam": f"{aday['boylam']:.5f}",
        "kapasite": kapasite_hesapla(aday["ad"], alt_tur, tur, buyukluk), "tur": tur, "profil": aday["profil"],
        "ucretsiz_dakika": dakika, "ucret_1saat": u1, "ucret_2saat": u2, "ucret_4saat": u4,
        "ucret_gunluk": ug, "abonman_aylik": ab,
        "acilis_saati": acilis, "kapanis_saati": kapanis, "hafta_sonu": hafta_sonu, "tarife_kaynagi": "tahmini",
    }


def bolge_olustur(bolge):
    cikti = SEED_KLASORU / f"{bolge}.csv"
    satirlar, ozet, hatali = [], [], []
    for plaka in sorted(BOLGELER[bolge]):
        il, buyukluk, _ = ILLER[plaka]
        hedef = OZEL_HEDEF.get(plaka, HEDEF_SAYI[buyukluk])
        print(f"[{plaka:02d}] {il}: OpenStreetMap sorgulanıyor...", flush=True)
        try:
            secilen = il_icin_sec(plaka)
        except RuntimeError as hata:
            print(f"     ATLANDI: {hata}", flush=True)
            hatali.append(il)
            continue
        il_satirlari = [satir_olustur(plaka, a) for a in secilen]
        satirlar.extend(il_satirlari)
        profiller = {}
        for s in il_satirlari:
            profiller[s["profil"]] = profiller.get(s["profil"], 0) + 1
        ozet.append((plaka, il, len(il_satirlari), hedef, profiller))

    if hatali:
        sys.exit(f"\nŞu iller alınamadı: {', '.join(hatali)}.\n"
                 "Dosya yazılmadı (eksik dosya oluşmasın diye). Birkaç dakika bekleyip AYNI komutu tekrar çalıştırın;\n"
                 "alınan iller önbellekte, baştan sorgulanmaz.")

    cikti.parent.mkdir(parents=True, exist_ok=True)
    with open(cikti, "w", encoding="utf-8", newline="") as f:
        yazici = csv.DictWriter(f, fieldnames=SUTUNLAR, lineterminator="\n")
        yazici.writeheader()
        yazici.writerows(satirlar)

    print("\nÖzet:")
    for plaka, il, sayi, hedef, profiller in ozet:
        uyari = "" if sayi >= min(hedef, 3) else "   <-- az otopark bulundu, elle ekleme gerekebilir"
        print(f"  {plaka:02d} {il:<11} {sayi:>2}/{hedef}  {profiller}{uyari}")
    print(f"\nToplam {len(satirlar)} otopark yazıldı: {cikti}\n")


def main():
    secenekler = ", ".join(BOLGELER)
    if len(sys.argv) != 2 or sys.argv[1] not in BOLGELER:
        sys.exit(f"Kullanım: python database/araclar/bolge_olustur.py <bölge>\nBölgeler: {secenekler}")
    bolge_olustur(sys.argv[1])


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit("\nDurduruldu. Tekrar çalıştırınca kaldığı yerden devam eder (sonuçlar önbellekte).")