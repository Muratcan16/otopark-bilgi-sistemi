# Veritabanı

Sorumlu: İrfan, Berk

PostgreSQL şema dosyaları (`.sql`), otopark listeleri (seed) ve **canlı araç giriş/çıkış verisinin üretilmesi**.

## Taslak tablolar

- **bolgeler**: id, ad
- **sehirler**: plaka (id), ad, bolge_id, veri_kaynagi (`api` / `simulasyon`)
- **otoparklar**: id, sehir_id, ad, ilce, enlem, boylam, kapasite, dolu_sayisi, tur, ucretsiz_dakika, son_guncelleme
- **arac_hareketleri**: id, otopark_id, tip (`giris` / `cikis`), zaman

## Seed verileri

`seed/` klasöründe her bölgenin otopark listesi (CSV) bulunur. Format için `docs/veri-uretim-rehberi.md` dosyasına bakın.
