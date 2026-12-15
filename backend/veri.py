"""Bölge, il ve otopark verisi.

İki kaynak var:
- **Veritabanı (PostgreSQL):** backend/.env içinde DATABASE_URL varsa. Doluluk, açık/kapalı (resmi tatiller dahil)
  ve doluluk eğilimi veritabanındaki `otopark_durumu` görünümünden gelir.
- **CSV:** DATABASE_URL yoksa database/seed/*.csv okunur (PostgreSQL kurmamış ekip üyeleri için).
  Bu durumda doluluk boştur ve açık/kapalı main.py'de hesaplanır.

İki kaynak da aynı biçimde sözlük döndürür; main.py'deki endpoint'ler ve site hangisinin kullanıldığını bilmez.
"""
import csv
import os
from pathlib import Path

from dotenv import load_dotenv

load_dotenv(Path(__file__).resolve().parent / ".env")
DATABASE_URL = os.getenv("DATABASE_URL")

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
# Veritabanı kullanılırken bu bilgi sehirler.veri_kaynagi sütunundan okunur.
API_ILLERI = {34, 35}

TARIFE_ALANLARI = ["ucret_1saat", "ucret_2saat", "ucret_4saat", "ucret_gunluk", "abonman_aylik"]


def tarife_oku(satir):
    """Tarife sütunları boşsa (ör. API otoparkı) None döner."""
    if satir.get("ucret_1saat") in (None, ""):
        return None
    tarife = {alan: int(satir[alan] or 0) for alan in TARIFE_ALANLARI}
    tarife["ucretsiz"] = all(v == 0 for v in tarife.values())
    tarife["kaynak"] = satir.get("tarife_kaynagi") or "tahmini"
    return tarife


def calisma_saatleri_oku(satir):
    """Saat sütunları boşsa her gün 24 saat açık kabul edilir."""
    acilis = satir.get("acilis_saati") or "00:00"
    kapanis = satir.get("kapanis_saati") or "24:00"
    return {
        "acilis": acilis,
        "kapanis": kapanis,
        "hafta_sonu_acik": (satir.get("hafta_sonu") or "acik") == "acik",
        "yirmi_dort_saat": acilis == "00:00" and kapanis == "24:00",
    }


# ================= CSV =================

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
                    "kaynak": "simulasyon",
                })

    sayac = {}
    for o in sorted(otoparklar, key=lambda o: o["plaka"]):
        sayac[o["plaka"]] = sayac.get(o["plaka"], 0) + 1
        o["id"] = o["plaka"] * 1000 + sayac[o["plaka"]]
        o["dolu_sayisi"] = None
        o["doluluk_orani"] = None
        o["son_guncelleme"] = None
        o["egilim"] = None
        o["net_degisim_30dk"] = None
        o["acik_mi"] = None  # CSV modunda main.py hesaplar
        o["gecici_kapali"] = False
    return sorted(otoparklar, key=lambda o: o["id"])


# ================= Veritabanı =================

# veri_var: otoparkın hiç araç hareketi kaydı var mı? Simülasyon henüz o otopark için veri üretmediyse
# dolu_sayisi 0 görünür; bunu "boş" diye göstermemek için doluluk None gönderilir ("veri bekleniyor").
OTOPARK_SORGUSU = """
    SELECT d.*,
           (EXISTS (SELECT 1 FROM arac_hareketleri h WHERE h.otopark_id = d.id)
            OR EXISTS (SELECT 1 FROM arac_hareketleri_saatlik s WHERE s.otopark_id = d.id)) AS veri_var
      FROM otopark_durumu d
"""


_havuz = None


def _baglanti_ayarla(baglanti):
    """Her yeni bağlantıda bir kez. Bağlantı yazma sırasında koparsa Supabase tarafında işlem açık kalıp
    otopark satırlarını kilitli tutuyordu; sonraki güncellemeler de bu kilidi bekleyip zaman aşımına
    uğruyordu (15.12.2026). Artık yarım kalan işlem 1 dakikada kendiliğinden kapanır, kilit en fazla
    15 saniye beklenir."""
    baglanti.execute("SET idle_in_transaction_session_timeout = '60s'")
    baglanti.execute("SET lock_timeout = '15s'")
    baglanti.commit()


def baglan():
    """Veritabanı bağlantısı (with ile kullanılır). Bağlantılar bir havuzda açık tutulup tekrar kullanılır:
    Supabase uzak bir sunucuda olduğu için her istekte yeniden bağlanmak ~0,5 sn sürüyordu."""
    global _havuz
    if _havuz is None:
        from psycopg.rows import dict_row
        from psycopg_pool import ConnectionPool
        _havuz = ConnectionPool(
            DATABASE_URL, min_size=1, max_size=5, open=True,
            kwargs={"row_factory": dict_row, "connect_timeout": 5},
            check=ConnectionPool.check_connection,   # kopmuş bağlantıyı kullanmadan önce yeniler
            configure=_baglanti_ayarla,
        )
    return _havuz.connection(timeout=10)


def kapat():
    """Sunucu kapanırken havuzdaki bağlantıları düzgünce kapatır."""
    global _havuz
    if _havuz is not None:
        _havuz.close()
        _havuz = None


def _satirdan_otopark(r):
    veri_var = r["veri_var"] or r["kaynak"] != "simulasyon"
    return {
        "id": r["id"],
        "plaka": r["sehir_id"],
        "ad": r["ad"],
        "ilce": r["ilce"],
        "adres": r["adres"],
        "enlem": r["enlem"],
        "boylam": r["boylam"],
        "kapasite": r["kapasite"],
        "tur": r["tur"],
        "profil": r["profil"],
        "ucretsiz_dakika": r["ucretsiz_dakika"] or 0,
        "tarife": tarife_oku(r),
        "calisma_saatleri": calisma_saatleri_oku(r),
        "kaynak": r["kaynak"],
        "dolu_sayisi": r["dolu_sayisi"] if veri_var else None,
        "doluluk_orani": float(r["doluluk_orani"]) if veri_var and r["doluluk_orani"] is not None else None,
        "son_guncelleme": r["son_guncelleme"].isoformat() if veri_var and r["son_guncelleme"] else None,
        "egilim": r["egilim"],
        "net_degisim_30dk": r["net_degisim_30dk"],
        "acik_mi": r["acik_mi"],  # resmi tatilleri ve geçici kapanmayı da bilir
        "gecici_kapali": r.get("gecici_kapali", False),  # API "şu an kapalı" dedi (İSPARK isOpen = 0)
    }


def otoparklari_db(otopark_id=None, plaka=None, bolge_id=None, profil=None):
    kosullar, degerler = [], []
    for sutun, deger in (("d.id", otopark_id), ("d.sehir_id", plaka), ("d.bolge_id", bolge_id), ("d.profil", profil)):
        if deger is not None:
            kosullar.append(f"{sutun} = %s")
            degerler.append(deger)
    sorgu = OTOPARK_SORGUSU + (" WHERE " + " AND ".join(kosullar) if kosullar else "") + " ORDER BY d.id"
    with baglan() as c:
        return [_satirdan_otopark(r) for r in c.execute(sorgu, degerler)]


def api_illeri_db():
    with baglan() as c:
        return {r["plaka"] for r in c.execute("SELECT plaka FROM sehirler WHERE veri_kaynagi = 'api'")}
