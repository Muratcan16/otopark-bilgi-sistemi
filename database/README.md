# Veritabanı

Sorumlu: İrfan, Berk

PostgreSQL şema dosyaları (`.sql`), otopark listeleri (seed) ve **canlı araç giriş/çıkış verisinin üretilmesi**.

## Taslak tablolar

- **bolgeler**: id, ad
- **sehirler**: plaka (id), ad, bolge_id, veri_kaynagi (`api` / `simulasyon`)
- **otoparklar**: id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika,
  ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi,
  acilis_saati, kapanis_saati, hafta_sonu,
  **dolu_sayisi, son_guncelleme** (canlı veri — backend bu ikisini okur)
- **arac_hareketleri**: id, otopark_id, tip (`giris` / `cikis`), zaman

## Seed verileri

`seed/` klasöründe her bölgenin otopark listesi (CSV) bulunur. Format için `docs/veri-uretim-rehberi.md` dosyasına bakın.

### Hazır bölgeler

| Dosya              | Bölge         | İl | Otopark |
|--------------------|---------------|----|---------|
| `marmara.csv`      | Marmara       | 10 | 85      |
| `ege.csv`          | Ege           | 7  | 60      |
| `akdeniz.csv`      | Akdeniz       | 8  | 70      |
| `dogu_anadolu.csv` | Doğu Anadolu  | 14 | 81      |

Konumlar OpenStreetMap'teki gerçek kamu yerlerinden (hastane, üniversite, otogar, havalimanı, belediye, adliye) alındı.
**Kapasiteler tahminidir** (otopark türüne göre). İstanbul, İzmir ve Gaziantep API'den geleceği için dahil değildir.
