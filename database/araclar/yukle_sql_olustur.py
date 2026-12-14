"""database/seed/*.csv dosyalarından database/yukle.sql dosyasını üretir.

Çalıştırma (proje ana klasöründe):
    python database/araclar/yukle_sql_olustur.py

Sonra pgAdmin -> otopark veritabanı -> Query Tool -> database/yukle.sql -> F5

- Sadece Python'un kendi kütüphanelerini kullanır, pip gerekmez.
- yukle.sql tekrar tekrar çalıştırılabilir:
    * Yeni otopark -> eklenir, ilindeki sıradaki numarayı alır (ör. 16014)
    * Var olan otopark (aynı il + aynı ad) -> bilgileri güncellenir, NUMARASI DEĞİŞMEZ
    * Canlı doluluk (dolu_sayisi, son_guncelleme) ve araç hareketleri korunur
    * CSV'den çıkarılan otopark veritabanından da silinir (sadece simülasyon otoparkları;
      API'den gelen İSPARK/İzmir otoparklarına dokunulmaz)
- CSV'de bir otoparkın adını değiştirirseniz aşağıdaki ISIM_DEGISIKLIKLERI listesine ekleyin,
  yoksa yeni otopark sayılır ve yeni numara alır.
- Numaralar boş veritabanında backend'in CSV'den verdiği numaralarla birebir aynıdır
  (backend/veri.py ile aynı sıra: dosyalar alfabetik, sonra plakaya göre).
"""
import csv
import sys
from pathlib import Path

DATABASE = Path(__file__).resolve().parent.parent
SEED = DATABASE / "seed"
CIKTI = DATABASE / "yukle.sql"

SUTUNLAR = [
    "ad", "ilce", "adres", "enlem", "boylam", "kapasite", "tur", "profil", "ucretsiz_dakika",
    "ucret_1saat", "ucret_2saat", "ucret_4saat", "ucret_gunluk", "abonman_aylik", "tarife_kaynagi",
    "acilis_saati", "kapanis_saati", "hafta_sonu",
]
# CSV'de bir otoparkın ADINI değiştirdiyseniz buraya ekleyin: (plaka, eski ad, yeni ad).
# Böylece veritabanında yeni kayıt açılmaz, otopark numarası (ve favoriler) korunur.
ISIM_DEGISIKLIKLERI = [
    (38, "Hunat Otoparkı", "Kayseri Hunat Otoparkı"),
    (58, "Namoğlu Otoparkı", "Sivas Namoğlu Otoparkı"),
    (51, "Niğde Devlet Hastanesi Otoparkı", "Niğde Devlet Hastanesi Ek Hizmet Binası Otoparkı"),
]

SAYI = {"enlem", "boylam", "kapasite", "ucretsiz_dakika", "ucret_1saat", "ucret_2saat",
        "ucret_4saat", "ucret_gunluk", "abonman_aylik"}


def sql_deger(sutun, deger):
    deger = (deger or "").strip()
    if deger == "":
        return "NULL"
    if sutun in SAYI:
        float(deger)  # sayı değilse burada hata verir
        return deger
    return "'" + deger.replace("'", "''") + "'"


def main():
    satirlar = []
    for dosya in sorted(SEED.glob("*.csv")):
        if dosya.name == "ornek.csv":
            continue
        with open(dosya, encoding="utf-8") as f:
            for no, satir in enumerate(csv.DictReader(f), start=2):
                satir["_kaynak"] = f"{dosya.name}:{no}"
                satirlar.append(satir)
    satirlar.sort(key=lambda s: int(s["plaka"]))  # backend/veri.py ile aynı sıra

    hatalar, gorulen = [], set()
    komutlar = []
    for s in satirlar:
        plaka = int(s["plaka"])
        anahtar = (plaka, s["ad"].strip())
        if anahtar in gorulen:
            hatalar.append(f"{s['_kaynak']}: aynı ilde aynı ad iki kez: {s['ad']}")
            continue
        gorulen.add(anahtar)
        try:
            degerler = ", ".join(sql_deger(c, s.get(c)) for c in SUTUNLAR)
        except ValueError:
            hatalar.append(f"{s['_kaynak']}: sayı olması gereken bir alan sayı değil")
            continue
        guncelle = ", ".join(f"{c} = EXCLUDED.{c}" for c in SUTUNLAR[1:])
        komutlar.append(
            f"INSERT INTO otoparklar (id, sehir_id, {', '.join(SUTUNLAR)})\n"
            f"SELECT COALESCE(MAX(id), {plaka * 1000}) + 1, {plaka}, {degerler}\n"
            f"  FROM otoparklar WHERE sehir_id = {plaka}\n"
            f"ON CONFLICT (sehir_id, ad) DO UPDATE SET {guncelle};"
        )

    if len(satirlar) < 100:
        hatalar.append(f"sadece {len(satirlar)} otopark okundu; seed klasöründe CSV eksik olabilir")
    if hatalar:
        sys.exit("CSV'lerde hata var, yukle.sql yazılmadı:\n  " + "\n  ".join(hatalar))

    with open(CIKTI, "w", encoding="utf-8", newline="\n") as f:
        f.write("-- Bu dosya database/araclar/yukle_sql_olustur.py ile üretildi. Elle değiştirmeyin.\n")
        f.write("-- Önce schema.sql çalıştırılmış olmalı. Tekrar çalıştırılabilir.\n\n")
        f.write("BEGIN;\n\n")
        f.write("-- İsim değişiklikleri (numara korunur)\n")
        for plaka, eski, yeni in ISIM_DEGISIKLIKLERI:
            e, y = sql_deger("ad", eski), sql_deger("ad", yeni)
            f.write(f"UPDATE otoparklar SET ad = {y} WHERE sehir_id = {plaka} AND ad = {e}\n"
                    f"   AND NOT EXISTS (SELECT 1 FROM otoparklar WHERE sehir_id = {plaka} AND ad = {y});\n")
        f.write("\n")
        f.write("\n\n".join(komutlar))
        f.write("\n\n-- CSV'den çıkarılan simülasyon otoparkları silinir (araç hareketleriyle birlikte).\n"
                "-- Eklemelerden SONRA yapılır: silinen numara yeni bir otoparka verilmesin.\n"
                "DELETE FROM otoparklar o\n WHERE o.kaynak = 'simulasyon'\n"
                "   AND NOT EXISTS (SELECT 1 FROM (VALUES\n")
        f.write(",\n".join(f"        ({p}, {sql_deger('ad', a)})" for p, a in sorted(gorulen)))
        f.write("\n   ) AS csv(plaka, ad) WHERE csv.plaka = o.sehir_id AND csv.ad = o.ad);")
        f.write("\n\nCOMMIT;\n\n")
        f.write("-- Kontrol: bölge başına otopark sayısı\n")
        f.write("SELECT bolge, COUNT(*) AS otopark, COUNT(DISTINCT il) AS il, SUM(kapasite) AS toplam_kapasite\n"
                "  FROM otopark_durumu GROUP BY bolge ORDER BY bolge;\n")

    print(f"{len(komutlar)} otopark için {CIKTI.relative_to(DATABASE.parent)} yazıldı.")
    print("Sıradaki adım: pgAdmin -> otopark -> Query Tool -> bu dosyayı açın -> F5")


if __name__ == "__main__":
    main()
