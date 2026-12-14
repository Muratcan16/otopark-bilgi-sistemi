"""Bölge, il ve otopark verisi.

Şimdilik otoparklar database/seed/*.csv dosyalarından okunuyor.
Veritabanı hazır olunca bu dosyadaki fonksiyonlar PostgreSQL'den okuyacak şekilde değişecek;
main.py'deki endpoint'ler aynı kalacak.
"""
import csv
from pathlib import Path

SEED_KLASORU = Path(__file__).resolve().parent.parent / "database" / "seed"

BOLGELER = {
    1: "Marmara",
    2: "Ege",
    3: "Akdeniz",
    4: "İç Anadolu",
    5: "Karadeniz",
    6: "Doğu Anadolu",
    7: "Güneydoğu Anadolu",
}

# plaka: (il adı, bölge id)
ILLER = {
    1: ("Adana", 3), 2: ("Adıyaman", 7), 3: ("Afyonkarahisar", 2), 4: ("Ağrı", 6), 5: ("Amasya", 5),
    6: ("Ankara", 4), 7: ("Antalya", 3), 8: ("Artvin", 5), 9: ("Aydın", 2), 10: ("Balıkesir", 1),
    11: ("Bilecik", 1), 12: ("Bingöl", 6), 13: ("Bitlis", 6), 14: ("Bolu", 5), 15: ("Burdur", 3),
    16: ("Bursa", 1), 17: ("Çanakkale", 1), 18: ("Çankırı", 4), 19: ("Çorum", 5), 20: ("Denizli", 2),
    21: ("Diyarbakır", 7), 22: ("Edirne", 1), 23: ("Elazığ", 6), 24: ("Erzincan", 6), 25: ("Erzurum", 6),
    26: ("Eskişehir", 4), 27: ("Gaziantep", 7), 28: ("Giresun", 5), 29: ("Gümüşhane", 5), 30: ("Hakkari", 6),
    31: ("Hatay", 3), 32: ("Isparta", 3), 33: ("Mersin", 3), 34: ("İstanbul", 1), 35: ("İzmir", 2),
    36: ("Kars", 6), 37: ("Kastamonu", 5), 38: ("Kayseri", 4), 39: ("Kırklareli", 1), 40: ("Kırşehir", 4),
    41: ("Kocaeli", 1), 42: ("Konya", 4), 43: ("Kütahya", 2), 44: ("Malatya", 6), 45: ("Manisa", 2),
    46: ("Kahramanmaraş", 3), 47: ("Mardin", 7), 48: ("Muğla", 2), 49: ("Muş", 6), 50: ("Nevşehir", 4),
    51: ("Niğde", 4), 52: ("Ordu", 5), 53: ("Rize", 5), 54: ("Sakarya", 1), 55: ("Samsun", 5),
    56: ("Siirt", 7), 57: ("Sinop", 5), 58: ("Sivas", 4), 59: ("Tekirdağ", 1), 60: ("Tokat", 5),
    61: ("Trabzon", 5), 62: ("Tunceli", 6), 63: ("Şanlıurfa", 7), 64: ("Uşak", 2), 65: ("Van", 6),
    66: ("Yozgat", 4), 67: ("Zonguldak", 5), 68: ("Aksaray", 4), 69: ("Bayburt", 5), 70: ("Karaman", 4),
    71: ("Kırıkkale", 4), 72: ("Batman", 7), 73: ("Şırnak", 7), 74: ("Bartın", 5), 75: ("Ardahan", 6),
    76: ("Iğdır", 6), 77: ("Yalova", 1), 78: ("Karabük", 5), 79: ("Kilis", 7), 80: ("Osmaniye", 3),
    81: ("Düzce", 5),
}

# Verisi belediye API'lerinden gelen iller (sitede "CANLI" işaretiyle gösterilir).
# Gaziantep'in API'si bozuk olduğu için listede değil; diğer iller gibi simülasyonla çalışır.
API_ILLERI = {34, 35}


TARIFE_ALANLARI = ["ucret_1saat", "ucret_2saat", "ucret_4saat", "ucret_gunluk", "abonman_aylik"]


def tarife_oku(satir):
    """CSV'de tarife sütunları yoksa (henüz eklenmemişse) None döner."""
    if not satir.get("ucret_1saat"):
        return None
    tarife = {alan: int(satir[alan]) for alan in TARIFE_ALANLARI}
    tarife["ucretsiz"] = all(v == 0 for v in tarife.values())
    tarife["kaynak"] = satir.get("tarife_kaynagi") or "tahmini"
    return tarife


def calisma_saatleri_oku(satir):
    """CSV'de saat sütunları yoksa her gün 24 saat açık kabul edilir."""
    acilis = satir.get("acilis_saati") or "00:00"
    kapanis = satir.get("kapanis_saati") or "24:00"
    return {
        "acilis": acilis,
        "kapanis": kapanis,
        "hafta_sonu_acik": (satir.get("hafta_sonu") or "acik") == "acik",
        "yirmi_dort_saat": acilis == "00:00" and kapanis == "24:00",
    }


def otoparklari_yukle():
    """Tüm bölge CSV'lerini okur. Her otoparka plaka + sıra numarasından bir id verilir (ör. 16003)."""
    otoparklar = []
    for dosya in sorted(SEED_KLASORU.glob("*.csv")):
        if dosya.name == "ornek.csv":
            continue
        with open(dosya, encoding="utf-8") as f:
            for satir in csv.DictReader(f):
                plaka = int(satir["plaka"])
                otoparklar.append({
                    "plaka": plaka,
                    "ad": satir["ad"],
                    "ilce": satir["ilce"],
                    "adres": satir.get("adres") or None,
                    "enlem": float(satir["enlem"]),
                    "boylam": float(satir["boylam"]),
                    "kapasite": int(satir["kapasite"]),
                    "tur": satir["tur"],
                    "profil": satir["profil"],
                    "ucretsiz_dakika": int(satir["ucretsiz_dakika"]),
                    "tarife": tarife_oku(satir),
                    "calisma_saatleri": calisma_saatleri_oku(satir),
                })

    sayac = {}
    for o in sorted(otoparklar, key=lambda o: o["plaka"]):
        sayac[o["plaka"]] = sayac.get(o["plaka"], 0) + 1
        o["id"] = o["plaka"] * 1000 + sayac[o["plaka"]]
        # Canlı veri (veritabanı ekibi) hazır olunca dolacak
        o["dolu_sayisi"] = None
        o["son_guncelleme"] = None
    return sorted(otoparklar, key=lambda o: o["id"])
