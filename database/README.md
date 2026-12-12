# Veritabanı

Sorumlu: _İsim_, _İsim_

PostgreSQL şema dosyaları (`.sql`) ve örnek/seed veriler.

## Taslak tablolar

- **bolgeler**: id, ad
- **sehirler**: plaka (id), ad, bolge_id, veri_kaynagi (`api` / `simulasyon`)
- **otoparklar**: id, sehir_id, ad, ilce, enlem, boylam, kapasite, dolu_sayisi, tur, ucretsiz_dakika, son_guncelleme
- **arac_hareketleri**: id, otopark_id, tip (`giris` / `cikis`), zaman
