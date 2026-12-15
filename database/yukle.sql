-- Bu dosya database/araclar/yukle_sql_olustur.py ile üretildi. Elle değiştirmeyin.
-- Önce schema.sql çalıştırılmış olmalı. Tekrar çalıştırılabilir.

BEGIN;

-- İsim değişiklikleri (numara korunur)
UPDATE otoparklar SET ad = 'Kayseri Hunat Otoparkı' WHERE sehir_id = 38 AND ad = 'Hunat Otoparkı'
   AND NOT EXISTS (SELECT 1 FROM otoparklar WHERE sehir_id = 38 AND ad = 'Kayseri Hunat Otoparkı');
UPDATE otoparklar SET ad = 'Sivas Namoğlu Otoparkı' WHERE sehir_id = 58 AND ad = 'Namoğlu Otoparkı'
   AND NOT EXISTS (SELECT 1 FROM otoparklar WHERE sehir_id = 58 AND ad = 'Sivas Namoğlu Otoparkı');
UPDATE otoparklar SET ad = 'Niğde Devlet Hastanesi Ek Hizmet Binası Otoparkı' WHERE sehir_id = 51 AND ad = 'Niğde Devlet Hastanesi Otoparkı'
   AND NOT EXISTS (SELECT 1 FROM otoparklar WHERE sehir_id = 51 AND ad = 'Niğde Devlet Hastanesi Ek Hizmet Binası Otoparkı');

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Adana Şehir Hastanesi Otoparkı', 'Yüreğir', 'Kışla Mahallesi, Üniversite Kavşağı, 01230 Yüreğir/Adana', 37.02792, 35.34999, 1560, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Çukurova Üniversitesi Otoparkı', 'Sarıçam', 'Balcalı Mahallesi, Can Özşahinoğlu Bulvarı, 01330 Sarıçam/Adana', 37.05001, 35.35736, 670, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Yüreğir Otogarı Otoparkı', 'Yüreğir', 'Sinanpaşa Mahallesi, Kazım Başer Caddesi, 01220 Yüreğir/Adana', 36.99114, 35.34390, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Ceyhan Adliyesi Otoparkı', 'Ceyhan', 'Konakoğlu Mahallesi, Atatürk Caddesi, 01930 Ceyhan/Adana', 37.02366, 35.80715, 100, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Çukurova Üniversitesi Tıp Fakültesi Balcalı Hastanesi Otoparkı', 'Sarıçam', 'Balcalı Mahallesi, Mithat Özsan bulvarı, 01330 Sarıçam/Adana', 37.05633, 35.36214, 420, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Adana Alparslan Türkeş Bilim ve Teknoloji Üniversitesi Otoparkı', 'Sarıçam', 'Mehmet Akif Ersoy Mahallesi, 10. Sokak No:1, 01250 Sarıçam/Adana', 37.04334, 35.38703, 560, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Ceyhan Otogarı Otoparkı', 'Ceyhan', 'İstiklal Mahallesi, Otoban Bağlantı Yolu Bulvarı, 01940 Ceyhan/Adana', 37.02710, 35.83924, 160, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Dr. Ekrem Tok Ruh Sağlığı ve Hastalıkları Hastanesi Otoparkı', 'Çukurova', 'Belediye Evleri Mahallesi, 84313. Sokak, 01360 Çukurova/Adana', 37.05199, 35.26228, 220, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Adana Kadın Doğum ve Çocuk Hastalıkları Hastanesi Otoparkı', 'Seyhan', 'İstiklal Mahallesi, Bakımyurdu Caddesi, 01060 Seyhan/Adana', 36.98696, 35.31553, 170, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 1000) + 1, 1, 'Adana Karşıyaka Devlet Hastanesi Otoparkı', 'Yüreğir', 'Haydaroğlu Mahallesi, Adana-Karataş yolu No:6, 01375 Yüreğir/Adana', 36.98336, 35.33765, 220, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 1
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 2000) + 1, 2, 'Adıyaman Üniversitesi Eğitim Araştırma Hastanesi Otoparkı', 'Merkez', 'Yunus Emre Mahallesi, 29149. Sokak, 02200 Merkez/Adıyaman', 37.76705, 38.32322, 510, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 2
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 2000) + 1, 2, 'Nemrut Dağı Milli Parkı Otoparkı', 'Kâhta', 'Nemrut Dağı Milli Parkı, Kâhta/Adıyaman', 37.97628, 38.73744, 250, 'acik', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 2
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 2000) + 1, 2, 'Adıyaman Üniversitesi Otoparkı', 'Merkez', 'Altınşehir Mah., 30148. Sokak, 02000 Merkez/Adıyaman', 37.74783, 38.22508, 550, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 2
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 2000) + 1, 2, 'Adıyaman Otogar Otoparkı', 'Merkez', 'Ziyaretpayamlı, Yolcu Girişi, 02100 Merkez/Adıyaman', 37.77245, 38.32254, 130, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 2
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 2000) + 1, 2, 'Adıyaman Havalimanı Otoparkı', 'Merkez', 'Alibey, 02-26, Merkez/Adıyaman', 37.73059, 38.46813, 290, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 2
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 2000) + 1, 2, 'Adıyaman Adliyesi Otoparkı', 'Merkez', 'Yavuz Selim Mah., 639. Sokak, 02200 Merkez/Adıyaman', 37.76300, 38.26909, 120, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 2
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 3000) + 1, 3, 'Afyonkarahisar Sağlık Bilimleri Üniversitesi Hastanesi Otoparkı', 'Merkez', 'Sadıkbey Mahallesi, Turgut Özal Cd., 03211 Merkez/Afyonkarahisar', 38.78493, 30.46681, 390, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 3
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 3000) + 1, 3, 'Afyon Kocatepe Üniversitesi Ahmet Necdet Sezer Kampüsü Otoparkı', 'Merkez', 'Erenler Mahallesi, Karahisar Cd., Merkez/Afyonkarahisar', 38.83233, 30.52908, 670, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 3
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 3000) + 1, 3, 'Bolvadin Otogarı Otoparkı', 'Bolvadin', 'Erkmen Mahallesi, D675, Bolvadin/Afyonkarahisar', 38.72980, 31.04432, 130, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 3
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 3000) + 1, 3, 'Bolvadin Adliyesi Otoparkı', 'Bolvadin', 'Emrullah Mahallesi, Bolvadin/Afyonkarahisar', 38.71639, 31.04629, 140, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 3
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 3000) + 1, 3, 'Afyonkarahisar Devlet Hastanesi Otoparkı', 'Merkez', 'Selçuklu Mahallesi, 1455. Sokak, 03100 Merkez/Afyonkarahisar', 38.78348, 30.51372, 230, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 3
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 3000) + 1, 3, 'Sultandağı Devlet Hastanesi Otoparkı', 'Sultandağı', 'Yıldırım Mah., 03940 Sultandağı/Afyonkarahisar', 38.53484, 31.23898, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 3
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Ağrı Kadın ve Çocuk Hastanesi Otoparkı', 'Merkez', 'Fatih Mahallesi, Ağrı - Kağızman Yolu, 04100 Merkez/Ağrı', 39.72268, 43.04993, 210, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Ağrı İbrahim Çeçen Üniversitesi Otoparkı', 'Merkez', 'Fırat Mahallesi, Ağrı Çevre Yolu, 04200 Merkez/Ağrı', 39.72287, 42.99344, 550, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Ağrı Otogarı Otoparkı', 'Merkez', 'Alpaslan Mahallesi, Ağrı - Kağızman Yolu, 04100 Merkez/Ağrı', 39.71397, 43.05271, 140, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Ağrı Havaalanı Otoparkı', 'Merkez', 'Tutak - Ağrı Yolu, Merkez/Ağrı', 39.65792, 43.02364, 340, 'acik', 'otogar_havalimani', 10, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Ağrı Belediyesi Otoparkı', 'Merkez', 'Fırat Mahallesi, Ağrı Çevre Yolu, 04200 Merkez/Ağrı', 39.71661, 43.01704, 60, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Doğubayazıt Adliyesi Otoparkı', 'Doğubayazıt', 'Çiftepınar Mah., İshak Paşa Sarayı yolu, Doğubayazıt/Ağrı', 39.53955, 44.09522, 110, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Patnos Devlet Hastanesi Otoparkı', 'Patnos', 'Ağrı-Bitlis yolu, 04500 Patnos/Ağrı', 39.18927, 42.84275, 210, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 4000) + 1, 4, 'Diyadin Devlet Hastanesi Otoparkı', 'Diyadin', 'Fatih Mahallesi, Ağrı-Diyadin yolu, Diyadin/Ağrı', 39.55392, 43.66323, 180, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 4
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 5000) + 1, 5, 'Amasya Üniversitesi Sabuncuoğlu Şerefeddin Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Kirazlıdere Mahallesi, Turgut Özal Caddesi, 05200 Merkez/Amasya', 40.66126, 35.84704, 520, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 5
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 5000) + 1, 5, 'Amasya Belediyesi Açık Otoparkı', 'Merkez', 'Dere, Otopark, 05100 Merkez/Amasya', 40.65061, 35.83288, 170, 'acik', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 5
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 5000) + 1, 5, 'Amasya Üniversitesi Kirazlıdere Yerleşkesi Otoparkı', 'Merkez', 'Kirazlıdere Mahallesi, Turgut Özal Caddesi, 05200 Merkez/Amasya', 40.66485, 35.84709, 700, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 5
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 5000) + 1, 5, 'Amasya Şehirler Arası Otobüs Terminali Otoparkı', 'Merkez', 'Fındıklı, Amasya Otobüs Terminali, 05000 Merkez/Amasya', 40.70576, 35.80271, 160, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 5
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 5000) + 1, 5, 'Amasya Merzifon Havalimanı Otoparkı', 'Merzifon', 'Kümbet Hatun, Merzifon-Osmancık yolu, 05302 Merzifon/Amasya', 40.83809, 35.52504, 480, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 5
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 5000) + 1, 5, 'Amasya Belediyesi Otoparkı', 'Merkez', 'Yüzevler Mahallesi, Şehit Özcan Özen Sokak, 05100 Merkez/Amasya', 40.65023, 35.82823, 50, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 5
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Etlik Şehir Hastanesi Otoparkı', 'Yenimahalle', 'Varlık Mahallesi, Halil Sezai Erkut Caddesi, 06170 Yenimahalle/Ankara', 39.96367, 32.82779, 1490, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'EGO Park Et Devam Et Otoparkı', 'Çankaya', 'Nasuh Akar Mahallesi, Otopark Girişi, 06520 Çankaya/Ankara', 39.91497, 32.82554, 370, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Gazi Üniversitesi Maltepe Yerleşkesi Otoparkı', 'Çankaya', 'Anıttepe Mahallesi, Gazi Mustafa Kemal Bulvarı, 06570 Çankaya/Ankara', 39.93125, 32.84599, 570, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Şehirlerarası Otobüs Terminali (AŞTİ) Otoparkı', 'Yenimahalle', 'Beştepe Mahallesi, Mevlana Bulvarı, 06560 Yenimahalle/Ankara', 39.91820, 32.81238, 160, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Esenboğa Havalimanı Otoparkı', 'Akyurt', 'Esenboğa, Esenboğa Havalimanı Yolu, 06970 Akyurt/Ankara', 40.12806, 32.99500, 4000, 'kapali', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Adalet Sarayı Otoparkı', 'Altındağ', 'Hacı Bayram Mahallesi, Atatürk Bulvarı, 06101 Altındağ/Ankara', 39.93047, 32.85249, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Bilkent Şehir Hastanesi Otoparkı', 'Çankaya', 'Üniversiteler Mahallesi, 1604. Cadde, 06800 Çankaya/Ankara', 39.90074, 32.75701, 1730, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Sıhhiye Çok Katlı Otoparkı', 'Çankaya', 'Fidanlık Mahallesi, Aksu Caddesi, 06420 Çankaya/Ankara', 39.92592, 32.86005, 400, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Bölge Adliye Mahkemesi Ek Bina Otoparkı', 'Çankaya', 'Cumhuriyet Mahallesi, Mithatpaşa Caddesi, 06420 Çankaya/Ankara', 39.92514, 32.85599, 110, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Üniversitesi Tandoğan Yerleşkesi Otoparkı', 'Çankaya', 'Mebusevleri Mahallesi, Ören Sokak, 06570 Çankaya/Ankara', 39.93669, 32.83010, 470, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Gazi Üniversitesi Hastanesi Otoparkı', 'Yenimahalle', 'Emniyet Mahallesi, Bahriye Üçok Caddesi, 06560 Yenimahalle/Ankara', 39.93384, 32.82312, 640, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Atatürk Eğitim ve Araştırma Hastanesi Semt Polikliniği Otoparkı', 'Çankaya', 'Nasuh Akar Mahallesi, Türkocağı Caddesi, 06520 Çankaya/Ankara', 39.91175, 32.82582, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 6000) + 1, 6, 'Ankara Büyükşehir Belediyesi Otoparkı', 'Yenimahalle', 'Emniyet Mahallesi, Hipodrom Caddesi, 06560 Yenimahalle/Ankara', 39.93960, 32.83798, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 6
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Antalya Şehir Hastanesi Otoparkı', 'Kepez', 'Göçerler Mahallesi, Antalya Çevre Yolu, 07080 Kepez/Antalya', 36.95339, 30.66668, 1640, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Akdeniz Üniversitesi Otoparkı', 'Muratpaşa', 'Pınarbaşı Mahallesi, Dumlupınar Bulvarı, 07070 Muratpaşa/Antalya', 36.89385, 30.65089, 550, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Elmalı Otogarı Otoparkı', 'Elmalı', 'Kapmescit Mahallesi, Elmalı - Korkuteli Yolu, 07700 Elmalı/Antalya', 36.73227, 29.94080, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Antalya Havalimanı (AYT) Otoparkı', 'Muratpaşa', 'Altıntaş Mahallesi, 31196. Sokak, 07112 Muratpaşa/Antalya', 36.89994, 30.79819, 3560, 'acik', 'otogar_havalimani', 10, 140, 190, 300, 500, 7540, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Elmalı Adliyesi Otoparkı', 'Elmalı', 'Yeni Mahallesi, Adliye Cd., 07700 Elmalı/Antalya', 36.73402, 29.92552, 110, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Akdeniz Üniversitesi Hastanesi Otoparkı', 'Konyaaltı', 'Pınarbaşı Mahallesi, Dumlupınar Bulvarı, 07070 Konyaaltı/Antalya', 36.89749, 30.66262, 480, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Alanya Alaaddin Keykubat Üniversitesi Otoparkı', 'Alanya', 'Kestel Mahallesi, Atatürk caddesi, 07450 Alanya/Antalya', 36.52654, 32.08442, 560, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Finike Otogarı Otoparkı', 'Finike', 'Eski Mahallesi, 530. Sokak, 07750 Finike/Antalya', 36.30024, 30.14304, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Antalya Eğitim ve Araştırma Hastanesi Otoparkı', 'Muratpaşa', 'Varlık Mahallesi, Kazım Karabekir Caddesi, 07386 Muratpaşa/Antalya', 36.88981, 30.67824, 500, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 7000) + 1, 7, 'Antalya Atatürk Devlet Hastanesi Otoparkı', 'Muratpaşa', 'Üçgen Mahallesi, Sokullu Caddesi, 07386 Muratpaşa/Antalya', 36.89820, 30.69179, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 7
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 8000) + 1, 8, 'Artvin Devlet Hastanesi Otoparkı', 'Merkez', 'Çarşı Mahallesi, Hastane Caddesi, 08000 Merkez/Artvin', 41.18274, 41.81876, 150, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 8
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 8000) + 1, 8, 'Artvin Çoruh Üniversitesi - Şehir Yerleşkesi Otoparkı', 'Merkez', 'Çayağzı Mahallesi, Erzurum Caddesi, 08000 Merkez/Artvin', 41.18563, 41.83146, 520, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 8
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 8000) + 1, 8, 'Artvin Otogarı Otoparkı', 'Merkez', 'Milletbağı, Erzurum Caddesi, 08000 Merkez/Artvin', 41.17784, 41.84354, 100, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 8
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 8000) + 1, 8, 'Artvin Belediyesi Otoparkı', 'Merkez', 'Çarşı Mahallesi, Miralay Şükrü Bey Caddesi, 08000 Merkez/Artvin', 41.18206, 41.82133, 90, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 8
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Aydın Şehir Hastanesi Otoparkı', 'Efeler', 'Mimar Sinan Mahallesi, Şevketiye Bulvarı - Aydın Güney Çevreyolu, 09100 Efeler/Aydın', 37.83294, 27.78808, 1340, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Aydın Adnan Menderes Üniversitesi Otoparkı', 'Efeler', 'Zafer Mahallesi, 110. Sokak, 09100 Efeler/Aydın', 37.85827, 27.85309, 610, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Güzelçamlı Otogarı Otoparkı', 'Kuşadası', 'Davutlar - Güzelçamlı Yolu, Kuşadası/Aydın', 37.71590, 27.23004, 160, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Nazilli Adliyesi Otoparkı', 'Nazilli', 'Cumhuriyet Mahallesi, Denizli Aydın Yolu, 09800 Nazilli/Aydın', 37.91057, 28.32953, 110, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Adnan Menderes Üniversitesi Hastanesi Otoparkı', 'Efeler', 'Hasanefendi-Ramazan Paşa Mahallesi, Hastane Caddesi, 09020 Efeler/Aydın', 37.84841, 27.83505, 410, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Adnan Menderes Üniversitesi Güney Yerleşkesi Otoparkı', 'Koçarlı', 'Çakmar Mahallesi, Aydın - Koçarlı Yolu, Koçarlı/Aydın', 37.76045, 27.75460, 650, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Davutlar Otogarı Otoparkı', 'Kuşadası', 'Davutlar Mahallesi, Ahmet Yesevi Caddesi, Kuşadası/Aydın', 37.73533, 27.28513, 170, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Adnan Menderes Üniversitesi İlhami Ortekin Sağlık Merkezi Otoparkı', 'Efeler', 'Mimar Sinan Mahallesi, 1803 Sokak, 09100 Efeler/Aydın', 37.86161, 27.81503, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 9000) + 1, 9, 'Aydın Atatürk Devlet Hastanesi Otoparkı', 'Efeler', 'Cumhuriyet Mahallesi, Çine Bulvarı, 09020 Efeler/Aydın', 37.84049, 27.83989, 210, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 9
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Karesi Katlı Otoparkı 1', 'Karesi', 'Hisariçi Mahallesi, Dilek Sokak, 10010 Karesi/Balıkesir', 39.65058, 27.88203, 300, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Karesi Katlı Otoparkı 2', 'Karesi', 'Yıldırım Mahallesi, Balakan Sokak, 10010 Karesi/Balıkesir', 39.64876, 27.88409, 250, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Altıeylül Katlı Otoparkı', 'Altıeylül', 'Altı Eylül Mahallesi, Keçeci Sokak, 10100 Altıeylül/Balıkesir', 39.64454, 27.88261, 250, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Karesi Belediyesi Otoparkı', 'Karesi', 'Mirzabey Mahallesi, Edremit Caddesi No:119, 10030 Karesi/Balıkesir', 39.65334, 27.86794, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Balıkesir Atatürk Şehir Hastanesi Otoparkı', 'Altıeylül', 'Gaziosmanpaşa Mahallesi, 209. Sokak No:26, 10100 Altıeylül/Balıkesir', 39.61110, 27.88956, 1000, 'acik', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Balıkesir Devlet Hastanesi Otoparkı', 'Karesi', 'Atatürk Mahallesi, Turgut Reis Caddesi, 10010 Karesi/Balıkesir', 39.65413, 27.89204, 150, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Balıkesir Üniversitesi Hastanesi Otoparkı', 'Altıeylül', 'Çağış Mahallesi, Bigadiç - Balıkesir Yolu, 10145 Altıeylül/Balıkesir', 39.54892, 27.99995, 300, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Balıkesir Üniversitesi Çağış Yerleşkesi Otoparkı', 'Altıeylül', 'Çağış Mahallesi, Bigadiç - Balıkesir Yolu, 10145 Altıeylül/Balıkesir', 39.54180, 28.00741, 600, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Balıkesir Garı Otoparkı', 'Altıeylül', 'Kasaplar Mahallesi, Vasıf Çınar Caddesi, 10100 Altıeylül/Balıkesir', 39.64708, 27.88839, 80, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Bandırma Eğitim ve Araştırma Hastanesi Otoparkı', 'Bandırma', 'Yeni Mahallesi, Şehit Astsubay Mustafa Soner Varlık Caddesi No:6/15, 10200 Bandırma/Balıkesir', 40.33887, 27.93517, 300, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Bandırma Onyedi Eylül Üniversitesi Otoparkı', 'Bandırma', 'Yeni Mahallesi, Şehit Astsubay Mustafa Soner Varlık Caddesi No:19, 10200 Bandırma/Balıkesir', 40.33517, 27.93666, 400, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Bandırma Otobüs Terminali Otoparkı', 'Bandırma', '600 Evler Mahallesi, 2119 Sokak No:2/1, 10200 Bandırma/Balıkesir', 40.31642, 28.00895, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Edremit Devlet Hastanesi Otoparkı', 'Edremit', 'Gazicelal Mahallesi, İzmir - Çanakkale Yolu No:1, 10302 Edremit/Balıkesir', 39.57681, 27.04310, 150, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Edremit Otogarı Otoparkı', 'Edremit', 'Hamidiye Mahallesi, 525. Sokak, 10302 Edremit/Balıkesir', 39.59360, 27.01387, 100, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 10000) + 1, 10, 'Ayvalık Otogarı Otoparkı', 'Ayvalık', '150 Evler Mahallesi, İzmir - Çanakkale Yolu, 10400 Ayvalık/Balıkesir', 39.31775, 26.72099, 80, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 10
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 11000) + 1, 11, 'Bilecik Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Pelitözü Mahallesi, Bilecik - Yenişehir Yolu, 11230 Merkez/Bilecik', 40.18428, 29.96802, 430, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 11
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 11000) + 1, 11, 'Bilecik Şeyh Edebali Üniversitesi Otoparkı', 'Merkez', 'Hürriyet 2. OSB Mahallesi, 11-03, 11230 Merkez/Bilecik', 40.19004, 29.96682, 520, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 11
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 11000) + 1, 11, 'Bozüyük Otogarı Otoparkı', 'Bozüyük', 'Kasımpaşa Mahallesi, Bozüyük Çevre Yolu, 11300 Bozüyük/Bilecik', 39.89828, 30.04334, 150, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 11
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 11000) + 1, 11, 'Bilecik Belediyesi Otoparkı', 'Merkez', 'Cumhuriyet Mahallesi, Bilecik-Eskişehir Yolu, 11000 Merkez/Bilecik', 40.13748, 29.98261, 60, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 11
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 12000) + 1, 12, 'Solhan İlçe Devlet Hastanesi Otoparkı', 'Solhan', 'Yeşilova Mah., Şehit Mehmet Türksever Bulvarı, Solhan/Bingöl', 38.95957, 41.04011, 230, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 12
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 12000) + 1, 12, 'Bingöl Üniversitesi Otoparkı', 'Merkez', 'Selahaddin-i Eyyubi Mahallesi, Kale Caddesi, 12000 Merkez/Bingöl', 38.90087, 40.48550, 640, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 12
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 12000) + 1, 12, 'Bingöl Otogarı Otoparkı', 'Merkez', 'Simani Mah., Bingöl-Muş yolu, 12000 Merkez/Bingöl', 38.90548, 40.54338, 160, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 12
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 12000) + 1, 12, 'Bingöl Havalimanı Otoparkı', 'Merkez', 'Çayağzı Mahallesi, Bingöl-Diyarbakır yolu, Merkez/Bingöl', 38.86060, 40.59244, 440, 'acik', 'otogar_havalimani', 10, 40, 50, 75, 125, 1500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 12
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 13000) + 1, 13, 'Bitlis Tatvan Devlet Hastanesi Otoparkı', 'Tatvan', 'Karşıyaka Mahallesi, Bitlis-Tatvan yolu, 13000 Tatvan/Bitlis', 38.49090, 42.18919, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 13
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 13000) + 1, 13, 'Bitlis Eren Üniversitesi Rahva Yerleşkesi Otoparkı', 'Merkez', 'Beş Minare Mahallesi, Ahmet Eren Bulvarı, 13000 Merkez/Bitlis', 38.48140, 42.15823, 630, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 13
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 13000) + 1, 13, 'Tatvan Otogarı Otoparkı', 'Tatvan', 'Beş Minare Mahallesi, Bitlis-Tatvan yolu, 13000 Tatvan/Bitlis', 38.48845, 42.18845, 160, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 13
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 13000) + 1, 13, 'Bitlis Belediyesi Otoparkı', 'Merkez', 'Hüsrev Paşa Mahallesi, Ahmet Eren Bulvarı, 13000 Merkez/Bitlis', 38.42625, 42.12914, 60, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 13
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 14000) + 1, 14, 'AİBÜ İzzet Baysal Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Alpağut Mahallesi, Devlet Hastanesi İçyolu, 14300 Merkez/Bolu', 40.74876, 31.56567, 570, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 14
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 14000) + 1, 14, 'Bolu Katlı Otoparkı', 'Merkez', 'Büyükcami Mahallesi, Katlı Otopark, 14500 Merkez/Bolu', 40.73346, 31.60811, 310, 'kapali', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 14
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 14000) + 1, 14, 'Abant İzzet Baysal Üniversitesi Şehir Yerleşkesi Otoparkı', 'Merkez', 'Kültür Mahallesi, İstanbul-Ankara yolu, 14100 Merkez/Bolu', 40.73927, 31.60256, 660, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 14
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 14000) + 1, 14, 'Bolu Şehirlerarası Otobüs Terminali Otoparkı', 'Merkez', 'Paşaköy Mahallesi, Bolu Şehirlerarası Otobüs Terminali, 14300 Merkez/Bolu', 40.73421, 31.56872, 160, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 14
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 14000) + 1, 14, 'İzzet Baysal Kadın Doğum Hastanesi Otoparkı', 'Merkez', 'Karamanlı Mahallesi, Hastane Caddesi, 14100 Merkez/Bolu', 40.73306, 31.60086, 340, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 14
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 14000) + 1, 14, 'Boluspor Katlı Otoparkı', 'Merkez', 'Tabaklar Mahallesi, İzzet Baysal Caddesi, 14100 Merkez/Bolu', 40.73158, 31.60449, 370, 'kapali', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 14
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 15000) + 1, 15, 'Burdur Devlet Hastanesi Otoparkı', 'Merkez', 'Atatürk Mahallesi, Uğur Mumcu Caddesi No:4, 15100 Merkez/Burdur', 37.71322, 30.23018, 210, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 15
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 15000) + 1, 15, 'Mehmet Akif Ersoy Üniversitesi İstiklal Yerleşkesi Otoparkı', 'Merkez', 'Kurna Mahallesi, Antalya - Burdur Yolu, 15030 Merkez/Burdur', 37.68463, 30.33720, 550, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 15
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 15000) + 1, 15, 'Burdur Otogarı Otoparkı', 'Merkez', 'Bozkurt Mahallesi, Afyonkarahisar - Burdur Yolu, 15030 Merkez/Burdur', 37.73749, 30.30964, 130, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 15
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 15000) + 1, 15, 'Burdur Belediyesi Otoparkı', 'Merkez', 'Pazar Mahallesi, Otpazarı Sokak, 15030 Merkez/Burdur', 37.71776, 30.28683, 50, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 15
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Yüksek İhtisas Eğitim ve Araştırma Hastanesi Otoparkı', 'Yıldırım', 'Mimar Sinan Mahallesi, Mimar Sinan Bulvarı, 16310 Yıldırım/Bursa', 40.18489, 29.12881, 430, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Bursa Uludağ Üniversitesi Otoparkı', 'Nilüfer', 'Uludağ Üniversitesi, 16285 Nilüfer/Bursa', 40.23897, 28.86975, 580, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Mustafakemalpaşa Otogarı Otoparkı', 'Mustafakemalpaşa', 'Adalet Mahallesi, Cumhuriyet Bulvarı, Mustafakemalpaşa/Bursa', 40.04971, 28.37303, 140, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Bursa Yenişehir Havalimanı (YEI) Otoparkı', 'Yenişehir', 'Çardak Mahallesi, Yenişehir Havaalanı Yolu, Yenişehir/Bursa', 40.25823, 29.56497, 440, 'acik', 'otogar_havalimani', 10, 120, 160, 250, 400, 5000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Bursa Adliyesi Otoparkı', 'Osmangazi', 'Hacı İlyas Mahallesi, 5. Güler Sokak, 16040 Osmangazi/Bursa', 40.19271, 29.06956, 110, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Gürsu Cüneyt Yıldız Devlet Hastanesi Otoparkı', 'Gürsu', 'Zafer Mahallesi, Zafer Caddesi, 16580 Gürsu/Bursa', 40.22546, 29.17317, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Karacabey Otogarı Otoparkı', 'Karacabey', 'Tavşanlı Mahallesi, Bandırma Caddesi, Karacabey/Bursa', 40.21584, 28.35490, 170, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Çekirge Devlet Hastanesi Otoparkı', 'Osmangazi', 'Hüdavendigar Mahallesi, Dostlar Sokak, 16270 Osmangazi/Bursa', 40.20211, 29.01361, 170, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Bursa Devlet Hastanesi Otoparkı', 'Osmangazi', 'Alaaddin Mahallesi, Tangör Sokak, 16020 Osmangazi/Bursa', 40.18709, 29.05238, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'İlker Çelikcan Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı', 'Osmangazi', 'Hüdavendigar Mahallesi, Hastane Yokuşu Sokak, 16070 Osmangazi/Bursa', 40.20157, 29.01765, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Bursa Şehir Hastanesi Otoparkı', 'Nilüfer', 'Şehir Hastanesi Yolu No:1, 16250 Nilüfer/Bursa', 40.26852, 28.90771, 1800, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Bursa Şehirlerarası Otobüs Terminali Otoparkı', 'Osmangazi', 'Terminal Kavşağı, 16245 Osmangazi/Bursa', 40.26591, 29.05259, 350, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 16000) + 1, 16, 'Karacabey Belediyesi Katlı Otoparkı', 'Karacabey', 'Drama Mahallesi, 76. Sokak, Karacabey/Bursa', 40.21553, 28.35994, 250, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 16
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 17000) + 1, 17, 'Çanakkale 18 Mart Üniversitesi Araştırma ve Uygulama Hastanesi Otoparkı', 'Merkez', 'Cumhuriyet Mahallesi, Sahil Yolu Caddesi, 17110 Merkez/Çanakkale', 40.09609, 26.39070, 400, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 17
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 17000) + 1, 17, 'Çanakkale Onsekiz Mart Üniversitesi Otoparkı', 'Merkez', 'İzmir - Çanakkale Yolu, 17020 Merkez/Çanakkale', 40.11201, 26.42146, 560, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 17
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 17000) + 1, 17, 'Çanakkale 15 Temmuz Demokrasi Otogarı Otoparkı', 'Merkez', 'Karacaören Mahallesi, İzmir - Çanakkale Yolu, 17010 Merkez/Çanakkale', 40.15060, 26.45644, 170, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 17
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 17000) + 1, 17, 'Çanakkale Havalimanı Otoparkı', 'Merkez', 'Barbaros Mahallesi, Şehit Gürol Caddesi, 17000 Merkez/Çanakkale', 40.13451, 26.42969, 380, 'acik', 'otogar_havalimani', 10, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 17
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 17000) + 1, 17, 'Çanakkale Adliyesi Otoparkı', 'Merkez', 'Barbaros Mahallesi, İzmir - Çanakkale Yolu, 17020 Merkez/Çanakkale', 40.12362, 26.42170, 120, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 17
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 18000) + 1, 18, 'Çankırı Devlet Hastanesi Otoparkı', 'Merkez', 'Kırkevler, Sosyal Konutlar, 18200 Merkez/Çankırı', 40.62400, 33.60783, 140, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 18
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 18000) + 1, 18, 'Çankırı Karatekin Üniversitesi Otoparkı', 'Merkez', 'Kırkevler, Sosyal Konutlar, 18200 Merkez/Çankırı', 40.62217, 33.61909, 600, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 18
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 18000) + 1, 18, 'Çankırı Otobüs Terminali Otoparkı', 'Merkez', 'Abdulhalik Renda Mahallesi, D765, 18100 Merkez/Çankırı', 40.59249, 33.62013, 90, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 18
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 18000) + 1, 18, 'Çankırı Belediyesi Otoparkı', 'Merkez', 'Cumhuriyet Mahallesi, Atatürk Caddesi, 18100 Merkez/Çankırı', 40.60019, 33.61823, 140, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 18
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 19000) + 1, 19, 'Hitit Üniversitesi Çorum Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Yeniyol Mahallesi, Gazi Caddesi, 19000 Merkez/Çorum', 40.55668, 34.97161, 690, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 19
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 19000) + 1, 19, 'Çorum Hitit Üniversitesi Otoparkı', 'Merkez', 'Üçtutlar Mahallesi, Çorum-Samsun yolu, 19030 Merkez/Çorum', 40.57192, 34.98154, 550, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 19
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 19000) + 1, 19, 'Çorum Şehirler Arası Otobüs Terminali Otoparkı', 'Merkez', 'Çepni Mahallesi, Fen Lisesi Cd., 19040 Merkez/Çorum', 40.53777, 34.92465, 110, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 19
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 19000) + 1, 19, 'Çorum Belediyesi Otoparkı', 'Merkez', 'Yeniyol Mahallesi, Gazi Caddesi, 19000 Merkez/Çorum', 40.54992, 34.95459, 100, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 19
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 19000) + 1, 19, 'Hitit Üniversitesi Erol Olçok Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Çepni Mahallesi, İnönü Caddesi, 19100 Merkez/Çorum', 40.53302, 34.92650, 480, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 19
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 19000) + 1, 19, 'Çorum Adliyesi Otoparkı', 'Merkez', 'Ulukavak Mahallesi, Fatih Caddesi, 19040 Merkez/Çorum', 40.55651, 34.95508, 110, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 19
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Pamukkale Üniversitesi Tıp Fakültesi Hastanesi Otoparkı', 'Pamukkale', '6452 Sokak, 20160 Pamukkale/Denizli', 37.74165, 29.10746, 510, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Pamukkale Üniversitesi Kınıklı Yerleşkesi Otoparkı', 'Pamukkale', 'Kınıklı Mahallesi, Üniversite Caddesi, 20160 Pamukkale/Denizli', 37.73920, 29.10141, 540, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Acıpayam Otogarı Otoparkı', 'Acıpayam', 'Aşağı Mahallesi, Hastane Caddesi, Acıpayam/Denizli', 37.42866, 29.35230, 170, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Denizli Çardak Havaalanı Otoparkı', 'Çardak', 'Cumhuriyet Mahallesi, 20-28, 20360 Çardak/Denizli', 37.78603, 29.69734, 390, 'acik', 'otogar_havalimani', 10, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Denizli Büyükşehir Belediyesi Otoparkı', 'Merkezefendi', 'Altıntop Mahallesi, Lise Caddesi No:2, 20100 Merkezefendi/Denizli', 37.77351, 29.08651, 70, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Servergazi Devlet Hastanesi Otoparkı', 'Merkezefendi', 'Bereketler Mahallesi, Bereket Caddesi, 20040 Merkezefendi/Denizli', 37.77668, 29.01913, 220, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Sarayköy Otogarı Otoparkı', 'Sarayköy', 'Turan Mahallesi, D320;D585, 20300 Sarayköy/Denizli', 37.92498, 28.92759, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Denizli Devlet Hastanesi Otoparkı', 'Merkezefendi', 'Sırakapılar Mahallesi, Merkezefendi Caddesi, 20100 Merkezefendi/Denizli', 37.78369, 29.07928, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 20000) + 1, 20, 'Tavas Devlet Hastanesi Otoparkı', 'Tavas', 'Samanlık Mahallesi, Denizli - Tavas Yolu, 20500 Tavas/Denizli', 37.56523, 29.07466, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 20
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Diyarbakır SBÜ Gazi Yaşargil Eğitim ve Araştırma Hastanesi Otoparkı', 'Kayapınar', 'Talaytepe Mahallesi, Acil Giriş, 21070 Kayapınar/Diyarbakır', 37.98498, 40.13583, 590, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Dicle Üniversitesi Otoparkı', 'Sur', 'Fetih Mah., Fakülte yolu, 21280 Sur/Diyarbakır', 37.90448, 40.27499, 690, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Diyarbakır Otogarı Otoparkı', 'Bağlar', 'Bağcılar Mahallesi, Urfa Bulvarı, 21050 Bağlar/Diyarbakır', 37.92002, 40.13522, 200, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Diyarbakır Havalimanı Otoparkı', 'Yenişehir', 'Şehitlik Mahallesi, Havalimanı yolu, 21200 Yenişehir/Diyarbakır', 37.89232, 40.19921, 820, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Diyarbakır Adliyesi Otoparkı', 'Yenişehir', 'Yenişehir Mahallesi, Prof. Selahattin Yağcıoğlu Caddesi, 21300 Yenişehir/Diyarbakır', 37.92057, 40.23149, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Diyarbakır Selahaddin Eyyubi Devlet Hastanesi Otoparkı', 'Yenişehir', 'Yenişehir Mahallesi, Dr. Şeref İnalöz Caddesi, 21300 Yenişehir/Diyarbakır', 37.91859, 40.23986, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Çınar Devlet Hastanesi Otoparkı', 'Çınar', 'Gazi, Diyarbakır-Mardin yolu, Çınar/Diyarbakır', 37.73049, 40.40603, 280, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Bismil Devlet Hastanesi Otoparkı', 'Bismil', 'Köseli, Diyarbakır-Batman yolu, 21500 Bismil/Diyarbakır', 37.83690, 40.61226, 330, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Eğil İlçe Devlet Hastanesi Otoparkı', 'Eğil', 'Kale, Hz. Elyasa Türbesi Yolu, Eğil/Diyarbakır', 38.25816, 40.08551, 150, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Diyarbakır Bölge Adliye Mahkemesi Otoparkı', 'Bağlar', 'Bağcılar Mahallesi, 1217. Sokak, 21050 Bağlar/Diyarbakır', 37.91956, 40.14413, 100, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 21000) + 1, 21, 'Kocaköy Devlet Hastanesi Otoparkı', 'Kocaköy', 'Kaya Mah., 21-07, Kocaköy/Diyarbakır', 38.28555, 40.50271, 330, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 21
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 22000) + 1, 22, 'Trakya Üniversitesi Hastanesi Otoparkı', 'Merkez', 'Koca Sinan Mahallesi, Atatürk Bulvarı No:112, 22100 Merkez/Edirne', 41.63888, 26.61502, 480, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 22
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 22000) + 1, 22, 'Trakya Üniversitesi Balkan Yerleşkesi Otoparkı', 'Merkez', 'Koca Sinan Mahallesi, Ord. Prof. Dr. Cahit Arf Bulvarı, 22100 Merkez/Edirne', 41.64220, 26.61594, 670, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 22
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 22000) + 1, 22, 'Uzunköprü Otogarı Otoparkı', 'Uzunköprü', 'Atatürk Mahallesi, Hayrabolu Caddesi, 22300 Uzunköprü/Edirne', 41.26325, 26.70870, 150, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 22
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 22000) + 1, 22, 'Uzunköprü Adliyesi Otoparkı', 'Uzunköprü', 'Halise Hatun Mahallesi, Gazi Caddesi, 22200 Uzunköprü/Edirne', 41.26645, 26.68803, 120, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 22
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 22000) + 1, 22, 'Edirne Sultan 1. Murat Devlet Hastanesi Otoparkı', 'Merkez', 'Fatih Mahallesi, Alparslan Türkeş Bulvarı, 22100 Merkez/Edirne', 41.65409, 26.60474, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 22
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 22000) + 1, 22, 'Edirne Devlet Hastanesi Merkez Ünitesi Otoparkı', 'Merkez', 'Sarıcapaşa Mahallesi, Kadirhane Caddesi, 22100 Merkez/Edirne', 41.67469, 26.56088, 170, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 22
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 23000) + 1, 23, 'Elazığ Fethi Sekin Şehir Hastanesi Otoparkı', 'Merkez', 'Ulu Kent Mah., Kapalı Otopark Girişi, 23280 Merkez/Elazığ', 38.68893, 39.27137, 1400, 'kapali', 'hastane', 30, 25, 30, 40, 65, 700, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 23
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 23000) + 1, 23, 'Fırat Üniversitesi Otoparkı', 'Merkez', 'Üniversite Mahallesi, Gazi Caddesi, 23119 Merkez/Elazığ', 38.68378, 39.18752, 560, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 23
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 23000) + 1, 23, 'Elazığ Şehirlerarası Otobüs Terminali Otoparkı', 'Merkez', 'Aksaray Mahallesi, Elazığ Çevre Yolu, 23350 Merkez/Elazığ', 38.64618, 39.20880, 130, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 23
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 23000) + 1, 23, 'Fırat Üniversitesi Hastanesi Otoparkı', 'Merkez', 'Üniversite Mahallesi, Prof. Dr. Necmettin Erbakan Bulvarı, 23000 Merkez/Elazığ', 38.68190, 39.20529, 470, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 23
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 23000) + 1, 23, 'Palu Devlet Hastanesi Otoparkı', 'Palu', 'Kültür Mahallesi, 23-03, Palu/Elazığ', 38.69474, 39.92685, 170, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 23
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 24000) + 1, 24, 'Mengücek Gazi Eğitim ve Araştırma Hastanesi Işıkpınar Yerleşkesi Otoparkı', 'Merkez', 'Kurutilek Mahallesi, 24-01, 24002 Merkez/Erzincan', 39.78416, 39.47057, 480, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 24
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 24000) + 1, 24, 'Erzincan Binali Yıldırım Üniversitesi Yalnızbağ Yerleşkesi Otoparkı', 'Merkez', 'Yalnızbağ Mahallesi, Erzincan - Sivas Yolu, Merkez/Erzincan', 39.80560, 39.37724, 620, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 24
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 24000) + 1, 24, 'Erzincan Binali Yıldırım Otobüs Terminali Otoparkı', 'Merkez', 'Recep Tayyip Erdoğan Bulvarı, 24000 Merkez/Erzincan', 39.73222, 39.53439, 150, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 24
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 24000) + 1, 24, 'Erzincan Yıldırım Akbulut Havalimanı Otoparkı', 'Merkez', 'Çarşı Mahallesi, 24-26, 24050 Merkez/Erzincan', 39.71147, 39.51982, 430, 'acik', 'otogar_havalimani', 10, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 24
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 24000) + 1, 24, 'Mengücek Gazi Eğitim ve Araştırma Hastanesi Karaağaç Yerleşkesi Otoparkı', 'Merkez', 'Karaağaç Mahallesi, 13 Şubat Caddesi No:11, 24100 Merkez/Erzincan', 39.74463, 39.49305, 440, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 24
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Erzurum Bölge Eğitim ve Araştırma Hastanesi Otoparkı', 'Yakutiye', 'Üniversite Mahallesi, Çat Yolu Caddesi, 25100 Yakutiye/Erzurum', 39.88751, 41.23635, 470, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Atatürk Üniversitesi Otoparkı', 'Yakutiye', 'Üniversite Mahallesi, Besyo, 25700 Yakutiye/Erzurum', 39.90249, 41.24277, 620, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Erzurum Şehirlerarası Otobüs Terminali Otoparkı', 'Yakutiye', 'Çiftlik Mahallesi, Erzurum Çevre Yolu, Yakutiye/Erzurum', 39.96108, 41.22059, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Erzurum Havalimanı Otoparkı', 'Aziziye', 'Gezköy Mahallesi, E80 Karayolu Bulvarı, Aziziye/Erzurum', 39.94895, 41.17156, 550, 'acik', 'otogar_havalimani', 10, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Erzurum Büyükşehir Belediyesi Otoparkı', 'Yakutiye', 'Muratpaşa Mahallesi, Ömer Nasuhi Bilmen Caddesi No:2, 25700 Yakutiye/Erzurum', 39.90462, 41.26169, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Atatürk Üniversitesi Araştırma Hastanesi Otoparkı', 'Yakutiye', 'Üniversite Mahallesi, Ziraat Fakültesi Kavşağı, 25100 Yakutiye/Erzurum', 39.89691, 41.24001, 400, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Palandöken Devlet Hastanesi Otoparkı', 'Yakutiye', 'Muratpaşa Mahallesi, Fatih Sultan Mehmet Bulvarı, 25000 Yakutiye/Erzurum', 39.90072, 41.26773, 190, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Oltu İlçe Devlet Hastanesi Otoparkı', 'Oltu', 'Narman Caddesi, 25400 Oltu/Erzurum', 40.54032, 41.98745, 190, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 25000) + 1, 25, 'Aşkale Devlet Hastanesi Otoparkı', 'Aşkale', 'Bahçelievler Mahallesi, Erzincan - Erzurum Yolu, 25500 Aşkale/Erzurum', 39.91755, 40.68054, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 25
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Yunus Emre Devlet Hastanesi İki Eylül Hizmet Binası Otoparkı', 'Odunpazarı', 'Kırmızıtoprak Mahallesi, Ercan Sokak, 26010 Odunpazarı/Eskişehir', 39.77290, 30.51189, 280, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Anadolu Üniversitesi Otoparkı', 'Tepebaşı', 'Yeşiltepe Mahallesi, Bilgeç Caddesi, 26470 Tepebaşı/Eskişehir', 39.79190, 30.50052, 670, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Eskişehir Şehirlerarası Otobüs Terminali Otoparkı', 'Tepebaşı', 'Şeker Mahallesi, Sivrihisar-2 Caddesi, 26100 Tepebaşı/Eskişehir', 39.77572, 30.55291, 190, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Eskişehir Hasan Polatkan Havalimanı Otoparkı', 'Tepebaşı', 'Sütlüce Mahallesi, Eğitimciler Caddesi, 26555 Tepebaşı/Eskişehir', 39.81015, 30.51905, 960, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Eskişehir Adliye Sarayı Otoparkı', 'Odunpazarı', 'Kurtuluş Mahallesi, 1680. Sokak, 26026 Odunpazarı/Eskişehir', 39.76821, 30.53422, 50, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Yunus Emre Devlet Hastanesi Otoparkı', 'Tepebaşı', 'Uluönder Mahallesi, Fevzi Çakmak Caddesi, 26190 Tepebaşı/Eskişehir', 39.78580, 30.48863, 260, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Mihalıççık Gün Sazak Devlet Hastanesi Otoparkı', 'Mihalıççık', 'Medrese, 26-27, Mihalıççık/Eskişehir', 39.86997, 31.48900, 330, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Eskişehir Teknik Üniversitesi 2 Eylül Kampüsü Otoparkı', 'Tepebaşı', 'Gazipaşa Mahallesi, Eskişehir- Sarıcakaya yolu, 26555 Tepebaşı/Eskişehir', 39.81686, 30.53174, 510, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 26000) + 1, 26, 'Sivrihisar İlçe Devlet Hastanesi Otoparkı', 'Sivrihisar', 'Yunusemre Mahallesi, Atatürk Bulvarı, 26600 Sivrihisar/Eskişehir', 39.44038, 31.53593, 180, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 26
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep Şehir Hastanesi Otoparkı', 'Şahinbey', 'İbn-i Sina Mahallesi, Gaziantep Çevre Yolu, 27470 Şahinbey/Gaziantep', 37.01533, 37.38955, 1580, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep Katlı Otoparkı', 'Şahinbey', 'Karagöz Mahallesi, Dayı Ahmet Ağa Sokak, 27400 Şahinbey/Gaziantep', 37.06396, 37.37942, 210, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep Üniversitesi Merkez Yerleşkesi Otoparkı', 'Şehitkamil', '15 Temmuz Mahallesi, Üniversite Bulvarı, 27560 Şehitkamil/Gaziantep', 37.03533, 37.31111, 670, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep Otogar Otoparkı', 'Şehitkamil', 'Karacaahmet Mahallesi, Yolcu Girişi, 27590 Şehitkamil/Gaziantep', 37.10201, 37.40092, 250, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep Oğuzeli Uluslararası Havalimanı Otoparkı', 'Oğuzeli', 'Sazgın Mahallesi, 27-27, 27900 Oğuzeli/Gaziantep', 36.94846, 37.47768, 810, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Şehitkamil Belediyesi Otoparkı', 'Şehitkamil', 'Mücahitler Mahallesi, Ali Fuat Cebesoy Bulvarı, 27090 Şehitkamil/Gaziantep', 37.07231, 37.37885, 100, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep Üniversitesi Tıp Fakültesi Hastanesi Otoparkı', 'Şehitkamil', '15 Temmuz Mahallesi, Üniversite Bulvarı, 27560 Şehitkamil/Gaziantep', 37.04047, 37.31889, 680, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep Büyükşehir Belediyesi Otoparkı', 'Şehitkamil', 'Değirmiçem Mahallesi, 4. Cadde, 27090 Şehitkamil/Gaziantep', 37.06625, 37.37354, 80, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Dr. Ersin Arslan Eğitim ve Araştırma Hastanesi Mücahitler Ek Binası Otoparkı', 'Şehitkamil', 'Mücahitler Mahallesi, Gazi Muhtar Paşa Bulvarı, 27090 Şehitkamil/Gaziantep', 37.07633, 37.36961, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, 'Gaziantep İslam Bilim ve Teknoloji Üniversitesi Otoparkı', 'Şahinbey', 'Beştepe Mahallesi, 192090 Nolu Cadde, 27470 Şahinbey/Gaziantep', 36.97817, 37.30035, 460, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 27000) + 1, 27, '25 Aralık Devlet Hastanesi Otoparkı', 'Şehitkamil', 'Sarıgüllük Mahallesi, Zübeyde Hanım Bulvarı, 27060 Şehitkamil/Gaziantep', 37.06496, 37.36114, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 27
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 28000) + 1, 28, 'Giresun Kadın Doğum ve Çocuk Hastalıkları Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Çıtlakkale, Atatürk Blv., 28200 Merkez/Giresun', 40.91028, 38.34931, 360, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 28
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 28000) + 1, 28, 'Giresun Üniversitesi Nizamiye Yerleşkesi Otoparkı', 'Merkez', 'Nizamiye Mahallesi, Yüzbaşısuyu Caddesi, 28100 Merkez/Giresun', 40.91356, 38.38918, 520, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 28
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 28000) + 1, 28, 'Bulancak Otogarı Otoparkı', 'Bulancak', 'İsmet Paşa, Fatih Caddesi, 28302 Bulancak/Giresun', 40.93913, 38.23578, 160, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 28
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 28000) + 1, 28, 'Bulancak Belediyesi Otoparkı', 'Bulancak', 'Bulancak Mah., Şemsettin Caddesi, 28302 Bulancak/Giresun', 40.93785, 38.23169, 100, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 28
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 28000) + 1, 28, 'Giresun Üniversitesi Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Küçükköy, Eren Sokak, 28100 Merkez/Giresun', 40.89807, 38.43805, 650, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 28
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 28000) + 1, 28, 'Espiye Adliyesi Otoparkı', 'Espiye', 'Doğancı, Trabzon-Giresun yolu, 28600 Espiye/Giresun', 40.96129, 38.73923, 120, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 28
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 29000) + 1, 29, 'Gümüşhane Devlet Hastanesi Otoparkı', 'Merkez', 'Eskibağlar Mahallesi, 550 Basamaklı Merdiven, 29000 Merkez/Gümüşhane', 40.44249, 39.49838, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 29
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 29000) + 1, 29, 'Gümüşhane Üniversitesi Otoparkı', 'Merkez', 'Bağlarbaşı Mahallesi, 330 Basamaklı Merdiven, 29000 Merkez/Gümüşhane', 40.43829, 39.51677, 500, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 29
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 29000) + 1, 29, 'Gümüşhane Geçici Otobüs Terminali Otoparkı', 'Merkez', 'Hasanbey Mahallesi, 29-01, 29000 Merkez/Gümüşhane', 40.46078, 39.47263, 110, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 29
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 29000) + 1, 29, 'Gümüşhane Belediyesi Otoparkı', 'Merkez', 'Karşıyaka Mahallesi, Trabzon-Gümüşhane yolu, 29000 Merkez/Gümüşhane', 40.45862, 39.47881, 120, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 29
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 30000) + 1, 30, 'Hakkari Devlet Hastanesi Otoparkı', 'Merkez', 'Halife Derviş Mahallesi, Hakkari Van Bulvarı, 30000 Merkez/Hakkari', 37.57277, 43.73285, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 30
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 30000) + 1, 30, 'Hakkari Üniversitesi Zeynel Bey Yerleşkesi Otoparkı', 'Merkez', 'Halife Derviş Mahallesi, Hakkari Van Bulvarı, 30000 Merkez/Hakkari', 37.57209, 43.75377, 620, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 30
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 30000) + 1, 30, 'Yüksekova Otogarı Otoparkı', 'Yüksekova', 'Esenyurt Mah., İpek Yolu Caddesi, 30300 Yüksekova/Hakkari', 37.57259, 44.27967, 160, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 30
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 30000) + 1, 30, 'Hakkari Yüksekova Selahaddin Eyyubi Havalimanı Otoparkı', 'Yüksekova', 'Yeni Mahallesi, Çevre Yolu Caddesi, 30300 Yüksekova/Hakkari', 37.55183, 44.23310, 450, 'acik', 'otogar_havalimani', 10, 40, 50, 75, 125, 1500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 30
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Erzin Devlet Hastanesi Otoparkı', 'Erzin', 'Bahçelievler Mahallesi, İ. Sıtkı Kara Bulvarı, 31960 Erzin/Hatay', 36.94159, 36.21444, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Mustafa Kemal Üniversitesi Tayfun Sökmen Kampüsü Otoparkı', 'Antakya', 'Zülüflühan Mahallesi, Zülüflühan 22 Sokak, 31115 Antakya/Hatay', 36.33161, 36.19507, 650, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Antakya Otogarı Otoparkı', 'Antakya', 'Saraykent Mahallesi, Çevre Yolu Caddesi, 31030 Antakya/Hatay', 36.23162, 36.13639, 160, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Kırıkhan Adliyesi Otoparkı', 'Kırıkhan', 'Özyörük Mahallesi, Çevre Yolu Caddesi, 31440 Kırıkhan/Hatay', 36.48311, 36.36170, 110, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Hatay Devlet Hastanesi Otoparkı', 'Antakya', 'Alaattin Mahallesi, D420, 31175 Antakya/Hatay', 36.27014, 36.22428, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'İskenderun Teknik Üniversitesi Otoparkı', 'İskenderun', 'Meydan Mahallesi, İskenderun Teknik Üniversitesi, 31230 İskenderun/Hatay', 36.57791, 36.15138, 650, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Erzin Şehirlerarası Otobüs Terminali Otoparkı', 'Erzin', 'Hürriyet Mahallesi, Hanife Soylu Bulvarı, 31960 Erzin/Hatay', 36.97258, 36.14035, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'İskenderun Devlet Hastanesi Otoparkı', 'İskenderun', 'Esentepe Mahallesi, Şht. J. Uzm. Çvş. Mevlüt Küçük Caddesi, 31300 İskenderun/Hatay', 36.56860, 36.16651, 230, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Kırıkhan Devlet Hastanesi Otoparkı', 'Kırıkhan', 'Mimar Sinan Mahallesi, İsmail Turan Bulvarı , 31440 Kırıkhan/Hatay', 36.48811, 36.33601, 230, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 31000) + 1, 31, 'Defne Devlet Hastanesi Otoparkı', 'Defne', 'Değirmenyolu Caddesi, 31160 Defne/Hatay', 36.16177, 36.12496, 170, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 31
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 32000) + 1, 32, 'Isparta Şehir Hastanesi Otoparkı', 'Merkez', 'Sanayi Mahallesi, Atatürk Bulvarı, 32100 Merkez/Isparta', 37.77709, 30.56099, 1620, 'kapali', 'hastane', 30, 25, 30, 40, 65, 700, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 32
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 32000) + 1, 32, 'Süleyman Demirel Üniversitesi Doğu Yerleşkesi Otoparkı', 'Merkez', 'Çünür Mahallesi, Isparta yolu, Merkez/Isparta', 37.83795, 30.53505, 620, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 32
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 32000) + 1, 32, 'Isparta Otogarı Otoparkı', 'Merkez', 'Çünür Mahallesi, 245. Cadde, 32200 Merkez/Isparta', 37.80996, 30.53813, 140, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 32
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 32000) + 1, 32, 'Isparta Süleyman Demirel Havalimanı Otoparkı', 'Keçiborlu', '32-78, 32700 Keçiborlu/Isparta', 37.85585, 30.36698, 370, 'acik', 'otogar_havalimani', 10, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 32
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 32000) + 1, 32, 'Yalvaç Adliyesi Otoparkı', 'Yalvaç', 'Pazaraşağı Mahallesi, 32-10 No:14, 32400 Yalvaç/Isparta', 38.29802, 31.17930, 110, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 32
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 32000) + 1, 32, 'Isparta Şehit Yunus Emre Devlet Hastanesi Otoparkı', 'Merkez', 'Sanayi Mahallesi, Atatürk Bulvarı, 32000 Merkez/Isparta', 37.78861, 30.57322, 210, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 32
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 32000) + 1, 32, 'Prof. Dr. Timuçin Baykul Engelsiz Ağız ve Diş Sağlığı Hastanesi Otoparkı', 'Merkez', 'Çünür Mahallesi, 277. Cadde, 32200 Merkez/Isparta', 37.82876, 30.53832, 210, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 32
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Mersin Şehir Hastanesi Otoparkı', 'Toroslar', 'Korukent Mahallesi, Mersin Şehir Hastanesi Morg, 33240 Toroslar/Mersin', 36.85535, 34.60846, 1600, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Mersin Üniversitesi Çiftlikköy Merkez Kampüsü Otoparkı', 'Yenişehir', 'Çiftlikköy Mahallesi, 32112 Sk., 33170 Yenişehir/Mersin', 36.78609, 34.53108, 650, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Anamur Otogarı Otoparkı', 'Anamur', 'Sağlık Mahallesi, Antalya - Mersin Yolu, 33640 Anamur/Mersin', 36.07233, 32.83449, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Çukurova Uluslararası Havalimanı Otoparkı', 'Tarsus', 'Çukurova Uluslararası Havalimanı Kargo Terminali, 33402 Tarsus/Mersin', 36.89409, 35.06466, 1540, 'acik', 'otogar_havalimani', 10, 120, 160, 250, 400, 5000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Yenişehir Belediyesi Ek Hizmet Birimi Otoparkı', 'Yenişehir', 'Hürriyet Mahallesi, Hüseyin Okan Merzeci Bulvarı, 33120 Yenişehir/Mersin', 36.79968, 34.60122, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Tarsus Adliyesi Otoparkı', 'Tarsus', 'Tozkoparan Zahit Mahallesi, D750, 33460 Tarsus/Mersin', 36.92963, 34.92267, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Mersin Toros Devlet Hastanesi Otoparkı', 'Akdeniz', 'Yeni Mahallesi, Toros Devlet Hastanesi, 33050 Akdeniz/Mersin', 36.80623, 34.63438, 190, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Tarsus Üniversitesi Otoparkı', 'Tarsus', 'Taşkuyu Mahallesi, Adana-Silifke Otoyolu, 33400 Tarsus/Mersin', 36.95309, 34.84896, 580, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Silifke Otogarı Otoparkı', 'Silifke', 'Mukaddem Mahallesi, 167 Sokak, 33950 Silifke/Mersin', 36.37518, 33.93527, 130, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Mezitli Belediyesi Otoparkı', 'Mezitli', 'Atatürk Mahallesi, Sanayi Caddesi No:24, 33170 Mezitli/Mersin', 36.76036, 34.54006, 70, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 33000) + 1, 33, 'Tarsus Devlet Hastanesi Otoparkı', 'Tarsus', 'Tekke Mahallesi, Donuktaş Caddesi No:27, 33440 Tarsus/Mersin', 36.91414, 34.90533, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 33
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1359 Sokak Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1359 Sokak Üzerinde Ve 1421 Sokak İle Kesişiminde, Konak/İzmir', 38.43308, 27.15047, 37, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1362 Sokak Yol Kenarı Otoparkı', 'Konak', 'İsmet Kaptan Mahallesi, 1362 Sokağın; Dr. Refik Saydam Bulvarı İle 1373 Sokak Arasındaki…, Konak/İzmir', 38.42627, 27.14133, 28, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'İzulaş Yol Kenarı Otoparkı', 'Konak', 'İsmet Kaptan Mahallesi, Dr. Refik Saydam Bulvarı Üzeri ; Montrö Meydanından Basmane…, Konak/İzmir', 38.42676, 27.14159, 17, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1380 Sokak Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, 1380 Sokağın; Cumhuriyet Bulvarı İle 1383 Sokak Kesişimi Arasındaki…, Konak/İzmir', 38.43157, 27.13813, 25, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1393 Sokak Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1393 Sokak Üzerindeki Otopark Cepleri, Konak/İzmir', 38.43249, 27.14507, 61, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1420 Sokak Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1420 Sokağın; Ali Çetinkaya Bulvarı İle Mimar Sinan Caddesi Arasında…, Konak/İzmir', 38.43229, 27.14977, 43, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1421 Sokak Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1421 Sokağın; Mimar Sinan Caddesi İle Can Kulduk Sokak Kesişimi İle…, Konak/İzmir', 38.43078, 27.15173, 60, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1486 Sokak Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1486 Sokak Üzerindeki Otopark Cepleri Kısmında, Konak/İzmir', 38.43427, 27.14838, 19, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Ali Çetinkaya Bulvarı Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, Ali Çetinkaya Bulvarının; Ziya Gökalp Bulvarı İle 1394 Sokak Kesişimi…, Konak/İzmir', 38.43335, 27.14820, 30, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Behçet Uz Çocuk Hastanesi Yol Kenarı Otoparkı', 'Konak', 'İsmet Kaptan Mahallesi, Sezer Doğan Sokağın (1374 Sokak ); Şehit Nevres Bulvarı İle 1373…, Konak/İzmir', 38.42777, 27.13946, 16, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Fuar 26 Ağustos Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, Kültürpark 26 Ağustos Kapısı Karşısı) Dr. Mustafa Enver Bey…, Konak/İzmir', 38.43143, 27.14455, 14, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Kazım Dirik Yol Kenarı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Vali Kazım Dirik Caddesinin; Gazi Osman Paşa Bulvarı İle Halit Ziya…, Konak/İzmir', 38.42543, 27.13523, 26, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '06:30', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Kız Meslek Lisesi Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, 1379 Sokağın; Vasıf Çınar Bulvarı İle 1378 Sokak Kesişimi Arasındaki…, Konak/İzmir', 38.42976, 27.13925, 37, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Konak Doğum Hastanesi (karşısı) Yol Kenarı Otoparkı', 'Konak', 'Sümer Mahallesi, 451 Sokak Üzerinde; Eski Konak Doğum Hastanesi Karşısındaki Otopark…, Konak/İzmir', 38.41525, 27.12947, 25, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Gündoğdu -2 Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, Plevne Bulvarının ; Cumhuriyet Bulvarı İle Talatpaşa Bulvarı Kesişimi…, Konak/İzmir', 38.43434, 27.14067, 34, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Mustafa Bey Caddesi -1 Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, Dr. Mustafa Enver Bey Caddesinin; Talatpaşa Bulvarı İle Plevne…, Konak/İzmir', 38.43267, 27.14006, 43, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Mustafa Bey Caddesi -2 Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, Dr. Mustafa Enver Bey Caddesinin; Plevne Bulvarı İle Şair Eşref…, Konak/İzmir', 38.43210, 27.14197, 52, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Necatibey Caddesi Yol Kenarı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Necati Bey Bulvarının; Gazi Osmanpaşa Bulvarı İle Gazi Bulvarı…, Konak/İzmir', 38.42516, 27.13581, 36, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '06:30', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Hürriyet Bulvarı Yol Kenarı Otoparkı', 'Konak', 'İsmet Kaptan Mahallesi, Hürriyet Bulvarının; 9 Eylül Meydanı İle 1362 Sokak Kesişimi Arasında…, Konak/İzmir', 38.42483, 27.14115, 40, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Plevne Bulvarı - 2 Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, Plevne Bulvarının; Dr. Mustafa Enver Bey Cad. İle Talatpaşa Bulv.…, Konak/İzmir', 38.43336, 27.14091, 19, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Liman -1 Yol Kenarı Otoparkı', 'Konak', 'Alsancak Mahallesi, 1. Kordon'' Da (atatürk Caddesi Üzerinde) 1476/1 Sokak İle 1479 Sokak…, Konak/İzmir', 38.44078, 27.14242, 56, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Liman -2 Yol Kenarı Otoparkı', 'Konak', 'Alsancak Mahallesi, 1. Kordon'' Da (atatürk Caddesi Üzerinde) 1479 Sokak İle Enver Dündar…, Konak/İzmir', 38.43936, 27.14189, 49, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Liman -3 Yol Kenarı Otoparkı', 'Konak', 'Alsancak Mahallesi, 1. Kordon'' Da (atatürk Caddesi Üzerinde) Enver Dündar Başak Sokak İle…, Konak/İzmir', 38.43806, 27.14139, 36, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Alman Konsolosluğu Yol Kenarı Otoparkı', 'Konak', 'Alsancak Mahallesi, 1. Kordon''da (atatürk Caddesi Üzerinde) Cumbalı Sokak İle Gündoğdu…, Konak/İzmir', 38.43579, 27.14036, 14, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Nato Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, 1. Kordon'' Da (atatürk Caddesi Üzerinde) Bedia Muvahhit Sokak İle Dr.…, Konak/İzmir', 38.43375, 27.13798, 35, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'İzmir Ticaret Odası Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, 1. Kordon'' Da (atatürk Caddesi Üzerinde) 1382 Sokak İle V.çınar Bulv.…, Konak/İzmir', 38.43201, 27.13630, 48, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'İzmir Sineması Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, 1. Kordon (atatürk Caddesi Üzerinde) V.çınar Bulv İle Mustafa Münir…, Konak/İzmir', 38.43083, 27.13526, 19, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Rektörlük - 1 (cumhuriyet Bulv. Üzerinde) Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, Cumhuriyet Bulvarının; Cumhuriyet Meydanı İle Talatpaşa Bulvarı…, Konak/İzmir', 38.43083, 27.13618, 34, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Rektörlük - 2 (cumhuriyet Bulv. Üzerinde) Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, Cumhuriyet Bulvarının; Cumhuriyet Meydanı İle Talatpaşa Bulvarı…, Konak/İzmir', 38.43189, 27.13725, 25, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Şair Eşref Bulvarı - 1 Yol Kenarı Otoparkı', 'Konak', 'İsmet Kaptan Mahallesi, Şehit Nevres Bulvarı Üzerinde; Sezer Doğan Sokak İle Şevket Özçelik…, Konak/İzmir', 38.42822, 27.13922, 37, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Şair Eşref Bulvarı - 2 Yol Kenarı Otoparkı', 'Konak', 'İsmet Kaptan Mahallesi, Şehit Nevres Bulvarı Üzerinde; Şevket Özçelik Sokak İle Cumhuriyet…, Konak/İzmir', 38.42840, 27.13764, 21, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Tekel - 1 Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1420 Sokak Üzerinde Eski Tekel Binaları Yanı) 1420 Sokağın; Ali…, Konak/İzmir', 38.43362, 27.14935, 38, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Tekel - 2 Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1420 Sokak Üzerinde Eski Tekel Binaları Yanı) 1420 Sokağın; 1486…, Konak/İzmir', 38.43466, 27.14904, 34, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Trt (1394 Sokak) Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1394 Sokağın; 1401 Sokak İle 1399 Sokak Arasında Kalan Kısmında, Konak/İzmir', 38.43194, 27.14787, 40, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Gündoğdu -1 Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, Cumhuriyet Bulvarının Talatpaşa Blv. Kesişimi İle Plevne Arasındaki…, Konak/İzmir', 38.43430, 27.13960, 133, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Ziya Gökalp Bulvarı - 1 Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, Ziya Gökalp Bulvarının; Ali Çetinkaya Bulvarı İle Dr. Mustafa Enver…, Konak/İzmir', 38.43231, 27.14648, 60, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Alsancak Devlet Hastanesi Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, Ali Çetinkaya Bulvarı Nın; Talat Paşa Bulvarı İle 1438 Sokak Kesişimi…, Konak/İzmir', 38.43446, 27.14303, 12, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, '1434 Sokak Yol Kenarı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1434 Sokağın; 1420 Sokak İle Ziya Gökalp Bulvarı Kesişimi Arasında…, Konak/İzmir', 38.43528, 27.14815, 24, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Akdeniz Caddesi Yol Kenarı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Akdeniz Caddesinin; Halit Ziya Bulvarı İle Cumhuriyet Bulvarı…, Konak/İzmir', 38.42703, 27.13446, 27, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Efes -1 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Gazi Osman Paşa Bulvarı Üzerinde; Gazi Osman Paşa Bulvarının; Halit…, Konak/İzmir', 38.42754, 27.13518, 26, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Efes -2 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Gazi Osman Paşa Bulvarı Üzerinde; Gazi Osman Paşa Bulv.nın Akdeniz…, Konak/İzmir', 38.42646, 27.13597, 23, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Hilton -1 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Gazi Osman Paşa Bulvarı Üzerinde; Gazi Osman Paşa Bulv.nın Necati Bey…, Konak/İzmir', 38.42554, 27.13656, 26, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Hilton -2 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Gazi Osman Paşa Bulvarı Üzerinde; Gazi Osman Paşa Bulv.nın Sezer…, Konak/İzmir', 38.42472, 27.13712, 16, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '21:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Eşrefpaşa Hastanesi Yol Kenarı Otoparkı', 'Konak', 'Yenişehir Mahallesi, Yenişehir Mh. 1145 Sokak Üzerinde (eşrefpaşa Hast.civarı, Konak/İzmir', 38.42414, 27.16116, 40, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '06:30', '16:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Vasıfçınar Bulvarı - 1 Yol Kenarı Otoparkı', 'Konak', 'Kültür Mahallesi, Vasıf Çınar Bulvarının; Lozan Meydanı İle 1379 Sokak Kesişimi Arasında, Konak/İzmir', 38.43015, 27.14068, 15, 'yol_ustu', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Çankaya Katlı Otoparkı', 'Konak', 'Namazgah Mahallesi, 939 Sokak No:1 Mezarlıkbaşı, Konak/İzmir', 38.42004, 27.13782, 1170, 'kapali', 'carsi', 15, 60, 60, 70, 120, 3000, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Alsancak Punta Otoparkı', 'Konak', 'Alsancak Mahallesi, 1475 Sokak No:2, Konak/İzmir', 38.44111, 27.14574, 550, 'kapali', 'carsi', 15, 60, 60, 70, 120, 2300, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Alsancak Tam Otomatik Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1408 Sokak No:8, Konak/İzmir', 38.43361, 27.14477, 280, 'kapali', 'carsi', 15, 60, 60, 70, 150, 3000, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Kültürpark Yer Altı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 26 Ağustos Kapısı Girişi Kültürpark İçi, Konak/İzmir', 38.43007, 27.14522, 594, 'kapali', 'carsi', 15, 60, 60, 70, 120, 3000, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Kahramanlar Katlı Otoparkı', 'Konak', 'Kahramanlar Mahallesi, 1424 Sokak No:21, Konak/İzmir', 38.42845, 27.15223, 1143, 'kapali', 'carsi', 15, 40, 40, 50, 80, 850, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Alsancak Yer Altı Otoparkı', 'Konak', 'Mimar Sinan Mahallesi, 1486 Sokak Atatürk Kapalı Spor Salonu Önü, Konak/İzmir', 38.43389, 27.14760, 133, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Mimar Kemalettin Katlı Otoparkı', 'Konak', 'Akdeniz Mahallesi, Mimar Kemalettin Caddesi No:7, Konak/İzmir', 38.42362, 27.13300, 194, 'kapali', 'carsi', 15, 60, 60, 70, 150, 3000, 'gercek', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Ahmed Adnan Saygun Sanat Merkezi Otoparkı', 'Konak', 'Mehmet Ali Akman Mahallesi, Mithatpaşa Caddesi No:1087/1, Konak/İzmir', 38.39743, 27.07832, 214, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Alaybey Katlı Otoparkı', 'Karşıyaka', 'Bahariye Mahallesi, Hidayet Erzeybek Caddesi No:28, Karşıyaka/İzmir', 38.46092, 27.12033, 561, 'kapali', 'carsi', 15, 40, 40, 50, 80, 1250, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Bahriye Üçok Yol Altı Otoparkı', 'Karşıyaka', 'Bahariye Mahallesi, Bahriye Üçok Bulvarı, Karşıyaka/İzmir', 38.46033, 27.11469, 268, 'kapali', 'carsi', 15, 60, 60, 70, 120, 3000, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Bornova Katlı Otoparkı', 'Bornova', 'Ergene Mahallesi, 554 Sokak No:5, Bornova/İzmir', 38.46505, 27.21503, 290, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Buca Kasaplar Meydanı Yeraltı Otoparkı', 'Buca', 'Menderes Mahallesi, 132 Sokak No:1/39, Buca/İzmir', 38.38831, 27.17466, 136, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Eşrefpaşa Katlı Otoparkı', 'Konak', 'Fatih Mahallesi, Birleşmiş Milletler Caddesi No:48/a, Konak/İzmir', 38.41070, 27.12765, 150, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Gaziemir Katlı Otoparkı', 'Gaziemir', 'Binbaşı Reşat Bey Mahallesi, Akçay Caddesino:33, Gaziemir/İzmir', 38.35703, 27.13597, 291, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '09:00', '17:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Hakimevleri Katlı Otoparkı', 'Konak', 'Çankaya Mahallesi, Bahattin Tatış Sokak No:17, Konak/İzmir', 38.40255, 27.09796, 465, 'kapali', 'carsi', 15, 40, 40, 50, 80, 1250, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Karabağlar Selvili Otoparkı', 'Karabağlar', 'Selvili Mahallesi, Şehit Pilot Volkan Koçyiğit Bulvarı No:44, Karabağlar/İzmir', 38.37791, 27.13154, 160, 'kapali', 'carsi', 15, 40, 40, 50, 80, 1000, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Yeşilyurt Kültür Merkezi Yeraltı Otoparkı', 'Karabağlar', 'Esenlik Mahallesi, Ordu Caddesi No: 106-110, Karabağlar/İzmir', 38.39765, 27.11203, 168, 'kapali', 'carsi', 15, 40, 40, 50, 80, 1250, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Göztepe Katlı Otoparkı', 'Konak', 'Göztepe Mahallesi, Susuzdede Parkı Altı, Konak/İzmir', 38.40047, 27.09430, 191, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Smyrna Tam Otomatik Otoparkı', 'Bayraklı', 'Adalet Mahallesi, 1600/3 Sokak No:12, Bayraklı/İzmir', 38.45187, 27.17636, 636, 'kapali', 'carsi', 15, 40, 40, 50, 100, 1200, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Yenişehir Gıda Çarşısı Otoparkı', 'Konak', 'Yenişehir Mahallesi, 1145/1 Sokak No:55, Konak/İzmir', 38.42588, 27.16275, 62, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '20:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Bostanlı Vapur İskelesi Otoparkı', 'Karşıyaka', 'Bostanlı Mahallesi, Hasan Ali Yücel Bulvarı No: 37/1, Karşıyaka/İzmir', 38.45342, 27.09826, 110, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Pelikan Otoparkı', 'Karşıyaka', 'Donanmacı Mahallesi, No:51, Karşıyaka/İzmir', 38.44990, 27.11292, 135, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Karşıyaka Anayasa Otoparkı', 'Karşıyaka', 'Tuna Mahallesi, Karşıyaka/İzmir', 38.45668, 27.12524, 133, 'acik', 'carsi', 15, 60, 60, 70, 120, 2500, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Karşıyaka İskele Otoparkı', 'Karşıyaka', 'Donanmacı Mahallesi, Karşıyaka/İzmir', 38.45436, 27.11893, 41, 'acik', 'carsi', 15, 60, 60, 70, 120, 0, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'İnciraltı Çınar Otoparkı', 'Balçova', 'Bahçelerarası Mahallesi, Balçova/İzmir', 38.40894, 27.03986, 353, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '08:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'İnciraltı Tiyatro Otoparkı', 'Balçova', 'Bahçelerarası Mahallesi, Balçova/İzmir', 38.40901, 27.03740, 253, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '08:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Kocakapı Otoparkı', 'Konak', 'Kocakapı Mahallesi, 1250 Sk, Konak/İzmir', 38.42151, 27.14920, 146, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '08:00', '15:30', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Güneşli Otoparkı', 'Konak', 'Güneşli Mahallesi, 515/3 Sokak No:10-20, Konak/İzmir', 38.40319, 27.12698, 136, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Gaziemir Sakarya Otoparkı', 'Gaziemir', 'Beyazevler Mahallesi, 341 Sokak No:1, Gaziemir/İzmir', 38.33603, 27.13534, 331, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Smyrna Açık Alan Otoparkı', 'Bayraklı', 'Adalet Mahallesi, 1586/14 Sk, Bayraklı/İzmir', 38.45278, 27.17718, 145, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 35000) + 1, 35, 'Hatay Pazar Yeri Katlı Otoparkı', 'Konak', 'Murat Reis Mahallesi, 255 Sokak No:11/2, Konak/İzmir', 38.40358, 27.11005, 328, 'kapali', 'carsi', 15, 40, 40, 50, 80, 1400, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 35
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 36000) + 1, 36, 'Kafkas Üniversitesi Sağlık Araştırma ve Uygulama Hastanesi Otoparkı', 'Merkez', 'Şehitler Mahallesi, Üniversite Sok., 36100 Merkez/Kars', 40.58869, 43.07297, 430, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 36
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 36000) + 1, 36, 'Kafkas Üniversitesi Otoparkı', 'Merkez', 'Karacaören Mahallesi, Alparslan Türkeş Bulvarı, 36100 Merkez/Kars', 40.58095, 43.05657, 690, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 36
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 36000) + 1, 36, 'Kars Otogarı Otoparkı', 'Merkez', 'Atatürk Mahallesi, Ardahan - Kars Yolu, 36000 Merkez/Kars', 40.63296, 43.13327, 150, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 36
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 36000) + 1, 36, 'Kars Harakani Havalimanı Otoparkı', 'Merkez', 'Örnek Mahallesi, Ali Gaffar Okkan Blv., 36100 Merkez/Kars', 40.56396, 43.11461, 460, 'acik', 'otogar_havalimani', 10, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 36
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 36000) + 1, 36, 'Kars Harakani Devlet Hastanesi Otoparkı', 'Merkez', 'Yenişehir Mahallesi, İsmail Aytemiz Blv., 36100 Merkez/Kars', 40.57321, 43.09136, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 36
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 36000) + 1, 36, 'Kars Kadın Doğum ve Çocuk Hastalıkları Hastanesi Otoparkı', 'Merkez', 'Fevzi Çakmak Mahallesi, 36-50, 36100 Merkez/Kars', 40.60454, 43.08356, 190, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 36
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 37000) + 1, 37, 'Kastamonu Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı', 'Merkez', 'Kuzeykent Mahallesi, 37-76, 37150 Merkez/Kastamonu', 41.41743, 33.78406, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 37
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 37000) + 1, 37, 'Kastamonu Üniversitesi Otoparkı', 'Merkez', 'Kuzeykent Mahallesi, Bilgin Sokak, 37150 Merkez/Kastamonu', 41.43338, 33.76510, 670, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 37
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 37000) + 1, 37, 'Kastamonu Otobüs Terminali Otoparkı', 'Merkez', 'Kuzeykent Mahallesi, D765, 37150 Merkez/Kastamonu', 41.41925, 33.79221, 120, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 37
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 37000) + 1, 37, 'Kastamonu Havalimanı Otoparkı', 'Merkez', 'Bulacık, Havalimanı, Merkez/Kastamonu', 41.31434, 33.79679, 530, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 37
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 37000) + 1, 37, 'Kastamonu Belediyesi Otoparkı', 'Merkez', 'Aktekke Mahallesi, Bakımevi Caddesi, 37200 Merkez/Kastamonu', 41.38221, 33.78071, 90, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 37
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 37000) + 1, 37, 'Kastamonu Devlet Hastanesi Otoparkı', 'Merkez', 'Kuzeykent Mahallesi, D765, 37150 Merkez/Kastamonu', 41.41802, 33.78845, 250, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 37
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kayseri Şehir Hastanesi Otoparkı', 'Kocasinan', 'Şeker Mahallesi, Muhsin Yazıcıoğlu Bulvarı, 38080 Kocasinan/Kayseri', 38.76810, 35.40903, 1730, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kayseri Hunat Otoparkı', 'Melikgazi', 'Seyitgazi, Yenisu Sokak, 38030 Melikgazi/Kayseri', 38.72208, 35.49369, 390, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Abdullah Gül Üniversitesi Sümer Kampüsü Otoparkı', 'Kocasinan', 'Sümer Mahallesi, Erkilet Bulvarı, 38080 Kocasinan/Kayseri', 38.73835, 35.47488, 690, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kayseri Yeşil Mahalle Mini Terminali Otoparkı', 'Kocasinan', 'Yeşil Mahallesi, Yüksel Sokak, 38040 Kocasinan/Kayseri', 38.75676, 35.46800, 190, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kayseri Erkilet Havalimanı Otoparkı', 'Kocasinan', 'Boztepe Mahallesi, Kaynar Sokak, 38040 Kocasinan/Kayseri', 38.77341, 35.49792, 1180, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kocasinan Belediyesi Otoparkı', 'Kocasinan', 'Gevher Nesibe Mahallesi, Tekin Sokak, 38010 Kocasinan/Kayseri', 38.72563, 35.48462, 70, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kayseri Eğitim ve Araştırma Hastanesi Otoparkı', 'Kocasinan', 'Sanayi Mahallesi, 6002. Caddesi, 38010 Kocasinan/Kayseri', 38.72724, 35.47816, 570, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kayseri Atatürk Otoparkı', 'Melikgazi', 'Şehit Nazımbey Mahallesi, Şehit Miralay Nazım Bey Bulvarı, 38120 Melikgazi/Kayseri', 38.71673, 35.48576, 180, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Kayseri Büyükşehir Belediyesi Otoparkı', 'Kocasinan', 'Sahabiye Mahallesi, Ahievran Caddesi, 38015 Kocasinan/Kayseri', 38.72524, 35.49663, 50, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Erciyes Üniversitesi Tıp Fakültesi Gevher Nesibe Hastanesi Otoparkı', 'Melikgazi', 'Köşk Mahallesi, Prof. Dr. Turhan Feyzioğlu Caddesi, 38039 Melikgazi/Kayseri', 38.70377, 35.52398, 690, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Erciyes Üniversitesi Otoparkı', 'Talas', 'Yenidoğan Mahallesi, Şehit Komandolar Caddesi, 38280 Talas/Kayseri', 38.70780, 35.53351, 440, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 38000) + 1, 38, 'Seyyid Burhanettin Devlet Hastanesi Otoparkı', 'Melikgazi', 'Erenköy Mahallesi, Akçiçek Sokağı, 38150 Melikgazi/Kayseri', 38.69189, 35.50545, 210, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 38
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 39000) + 1, 39, 'Kırklareli Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Yayla Mahallesi, Kırklareli Eğitim ve Araştırma Hastanesi, 39010 Merkez/Kırklareli', 41.74449, 27.22543, 440, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 39
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 39000) + 1, 39, 'Kırklareli Üniversitesi MYO Otoparkı', 'Merkez', 'Karahıdır Mahallesi, Yurt Sokak, 39000 Merkez/Kırklareli', 41.72050, 27.19299, 580, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 39
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 39000) + 1, 39, 'Lüleburgaz Otogarı Otoparkı', 'Lüleburgaz', 'Kocasinan Mahallesi, İstiklal Caddesi No:4, 39750 Lüleburgaz/Kırklareli', 41.40413, 27.34679, 150, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 39
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 39000) + 1, 39, 'Kırklareli Adliyesi Otoparkı', 'Merkez', 'Bademlik Mahallesi, Yoğuntaş - Kırklareli yolu, 39010 Merkez/Kırklareli', 41.73807, 27.20557, 130, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 39
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 39000) + 1, 39, 'Lüleburgaz Devlet Hastanesi Otoparkı', 'Lüleburgaz', 'İstiklal Mahallesi, Edirne - İstanbul Yolu No:170, 39750 Lüleburgaz/Kırklareli', 41.39810, 27.37314, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 39
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 39000) + 1, 39, 'Vize Devlet Hastanesi Otoparkı', 'Vize', 'Sağlık Sokak, 39400 Vize/Kırklareli', 41.58419, 27.75377, 210, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 39
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 40000) + 1, 40, 'Ahi Evran Üniversitesi Eğitim ve Araştırma Hastanesi Mucur Ek Hizmet Birimi Otoparkı', 'Mucur', 'Karşıyaka Mahallesi, 402. Sokak, Mucur/Kırşehir', 39.05558, 34.37031, 150, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 40
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 40000) + 1, 40, 'Kırşehir Ahi Evran Üniversitesi Merkez Yerleşkesi Otoparkı', 'Merkez', 'Kuşdilli, Bekir Sami Özbalcı Caddesi, 40000 Merkez/Kırşehir', 39.13677, 34.15555, 640, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 40
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 40000) + 1, 40, 'Kırşehir Otogarı Otoparkı', 'Merkez', 'Ahievran Mahallesi, Atatürk Caddesi, 40320 Merkez/Kırşehir', 39.17054, 34.14955, 140, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 40
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 40000) + 1, 40, 'Kırşehir Belediyesi Otoparkı', 'Merkez', 'Ahievran Mahallesi, Mehmet Ali Yapıcı Bulvarı, 40000 Merkez/Kırşehir', 39.14648, 34.16011, 130, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 40
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Şehir Hastanesi Otoparkı', 'İzmit', 'Tavşantepe Mahallesi, Şehir Hastanesi, 41060 İzmit/Kocaeli', 40.78309, 29.96064, 1540, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Üniversitesi Umuttepe Yerleşkesi Otoparkı', 'İzmit', 'Kabaoğlu Mahallesi, Kampüs İçi Yollar, 41001 İzmit/Kocaeli', 40.81874, 29.92291, 560, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Gölcük Otobüs Terminali Otoparkı', 'Gölcük', 'Piyalepaşa Mahallesi, Gölcük Otobüs Terminali, 41650 Gölcük/Kocaeli', 40.71020, 29.83974, 140, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Cengiz Topel Havalimanı Otoparkı', 'Kartepe', 'Sarımeşe Mahallesi, Suadiye Caddesi No:268, 41285 Kartepe/Kocaeli', 40.73378, 30.08354, 380, 'acik', 'otogar_havalimani', 10, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kartepe Belediyesi Otoparkı', 'Kartepe', 'Fatih Sultan Mehmet Mahallesi, Macera Sokak, 41250 Kartepe/Kocaeli', 40.73516, 30.02926, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Adliyesi Otoparkı', 'İzmit', 'Karabaş Mahallesi, Gazanfer Bilge Bulvarı, 41040 İzmit/Kocaeli', 40.76359, 29.93993, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Şehir Hastanesi Fiziksel Tıp ve Rehabilitasyon (FTR) Otoparkı', 'İzmit', 'Tavşantepe Mahallesi, Anadolu Otoyolu, 41060 İzmit/Kocaeli', 40.78384, 29.95520, 320, 'acik', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Üniversitesi Arslanbey Yerleşkesi Otoparkı', 'Kartepe', 'Ataşehir Mahallesi, İzmit Caddesi, 41285 Kartepe/Kocaeli', 40.71037, 30.02472, 650, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Şehirlerarası Otobüs Terminali Otoparkı', 'İzmit', 'Yahyakaptan Mahallesi, İzmit Otogar, 41050 İzmit/Kocaeli', 40.77610, 29.97423, 140, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Derince Belediyesi Otoparkı', 'Derince', 'Sırrıpaşa Mahallesi, Pazar Sokak, 41900 Derince/Kocaeli', 40.75796, 29.82600, 70, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Üniversitesi Tıp Fakültesi Hastanesi Otoparkı', 'İzmit', 'Kabaoğlu Mahallesi, Personal Otoparkı, 41001 İzmit/Kocaeli', 40.82476, 29.91898, 470, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'Kocaeli Derince Eğitim ve Araştırma Hastanesi Otoparkı', 'Derince', 'İbnisina Mahallesi, SSK Derince Hastanesi, 41900 Derince/Kocaeli', 40.76135, 29.81236, 430, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 41000) + 1, 41, 'SEKA Devlet Hastanesi Otoparkı', 'İzmit', 'Yenidoğan Mahallesi, Mehmet Ali Kağıtçı Sokak, 41100 İzmit/Kocaeli', 40.76382, 29.90009, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 41
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Meram Devlet Hastanesi Otoparkı', 'Meram', 'Ayanbey Mahallesi, Yeni Meram Caddesi, 42140 Meram/Konya', 37.86103, 32.44600, 280, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Zindankale Katlı Otoparkı', 'Selçuklu', 'İhsaniye Mahallesi, Müneccimbaşı Sokak, 42040 Selçuklu/Konya', 37.87346, 32.48716, 370, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Konya Teknik Üniversitesi Sürekli Eğitim Uygulama ve Araştırma Merkezi Otoparkı', 'Karatay', 'Şemsitebrizi Mahallesi, Mazhar Babalık Sokak, 42030 Karatay/Konya', 37.87323, 32.49455, 150, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Konya Karatay Otobüs Terminali Otoparkı', 'Karatay', 'Sarıyakup Mahallesi, Garaj Caddesi, 42020 Karatay/Konya', 37.86469, 32.50365, 250, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Konya Havalimanı Otoparkı', 'Selçuklu', 'Aşağıpınarbaşı Mahallesi, Aliya İzzet Begoviç Caddesi, 42250 Selçuklu/Konya', 37.98345, 32.56470, 1050, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Konya Adalet Sarayı Otoparkı', 'Karatay', 'Akabe Mahallesi, Cemil Çiçek Caddesi, 42020 Karatay/Konya', 37.86208, 32.54503, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Beyhekim Devlet Hastanesi Otoparkı', 'Selçuklu', 'Beyhekim Mahallesi, Haydar Koyuncu Caddesi, 42130 Selçuklu/Konya', 37.98836, 32.48388, 300, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Şems Katlı Otoparkı', 'Karatay', 'Şemsitebrizi Mahallesi, 19 Mayıs Sokak, 42040 Karatay/Konya', 37.87453, 32.49583, 330, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Çumra Adliye Otoparkı', 'Çumra', '72441. Sokak, 42500 Çumra/Konya', 37.56975, 32.78192, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Çumra Devlet Hastanesi Otoparkı', 'Çumra', 'Meydan Mahallesi, Hastane Caddesi, 42500 Çumra/Konya', 37.57241, 32.74588, 180, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Necmettin Erbakan Üniversitesi Meram Sağlık Yerleşkesi Otoparkı', 'Meram', 'Köyceğiz Mahallesi, Beyşehir Çevre Yolu, 42090 Meram/Konya', 37.87622, 32.43137, 610, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 42000) + 1, 42, 'Sarayönü Devlet Hastanesi Otoparkı', 'Sarayönü', 'Saraç Mahallesi, 42-02, Sarayönü/Konya', 38.26166, 32.40796, 300, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 42
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 43000) + 1, 43, 'Kütahya Şehir Hastanesi Otoparkı', 'Merkez', 'Bölücek Mahallesi, Hasan Polatkan Caddesi No:19, 43100 Merkez/Kütahya', 39.42641, 29.95870, 1440, 'kapali', 'hastane', 30, 25, 30, 40, 65, 700, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 43
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 43000) + 1, 43, 'Dumlupınar Üniversitesi Germiyan Yerleşkesi Otoparkı', 'Merkez', 'Dumlupınar Mahallesi, Kervansaray Caddesi, 43020 Merkez/Kütahya', 39.39241, 30.03985, 610, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 43
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 43000) + 1, 43, 'Tavşanlı Otogarı Otoparkı', 'Tavşanlı', 'Çukurköy Mahallesi, Kütahya - Balıkesir Yolu, 43300 Tavşanlı/Kütahya', 39.53922, 29.51794, 160, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 43
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 43000) + 1, 43, 'Zafer Havalimanı Otoparkı', 'Altıntaş', 'Alibey Mahallesi, Kütahya - Dumlupınar Yolu, 43800 Altıntaş/Kütahya', 39.10902, 30.13713, 450, 'acik', 'otogar_havalimani', 10, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 43
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 43000) + 1, 43, 'Kütahya Şehir Hastanesi Yoncalı Yerleşkesi Otoparkı', 'Merkez', 'Yoncalı Mahallesi, Kütahya - Balıkesir Yolu, Merkez/Kütahya', 39.50104, 29.82950, 420, 'acik', 'hastane', 30, 25, 30, 40, 65, 700, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 43
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 43000) + 1, 43, 'DPÜ Kütahya Evliya Çelebi Eğitim ve Araştırma Hastanesi Ek Bina Otoparkı', 'Merkez', 'Saray Mahallesi, Fatih Sultan Mehmet Bulvarı, 43030 Merkez/Kütahya', 39.41722, 29.99045, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 43
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Malatya Eğitim ve Araştırma Hastanesi Otoparkı', 'Yeşilyurt', 'Özalper Mahallesi, Yeni Hastane Caddesi, 44000 Yeşilyurt/Malatya', 38.34875, 38.28027, 460, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'İnönü Üniversitesi Otoparkı', 'Battalgazi', 'Üniversite Mahallesi, Güney Kuşak Yolu, Battalgazi/Malatya', 38.32768, 38.43611, 610, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Malatya Otogarı (MAŞTİ) Otoparkı', 'Yeşilyurt', 'Cevatpaşa Mahallesi, Turgut Özal Bulvarı, 44080 Yeşilyurt/Malatya', 38.34164, 38.25610, 140, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Malatya Havalimanı Otoparkı', 'Akçadağ', 'Aşağıörükçü Mahallesi, Havaalanı Bulvarı, Akçadağ/Malatya', 38.43513, 38.08965, 440, 'acik', 'otogar_havalimani', 10, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Malatya Onkoloji Hastanesi Otoparkı', 'Battalgazi', 'Üniversite Mahallesi, Elazığ Bulvarı, Battalgazi/Malatya', 38.33690, 38.42992, 170, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Malatya Turgut Özal Üniversitesi Otoparkı', 'Battalgazi', 'Alacakapı Mahallesi, Kırkgöz Caddesi, 44210 Battalgazi/Malatya', 38.46543, 38.35703, 690, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Battalgazi Devlet Hastanesi Otoparkı', 'Battalgazi', 'Fırat Mahallesi, Zencefil Sokak, 44300 Battalgazi/Malatya', 38.34684, 38.33407, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Darende Hulusi Efendi Devlet Hastanesi Otoparkı', 'Darende', 'Heyiketeği Mahallesi, 44-80, 44700 Darende/Malatya', 38.56735, 37.48920, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 44000) + 1, 44, 'Yeşilyurt Hasan Çalık Devlet Hastanesi Otoparkı', 'Yeşilyurt', 'Yakınca Mahallesi, Adıyaman Yolu Bulvarı, 44100 Yeşilyurt/Malatya', 38.30414, 38.24942, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 44
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Manisa Şehir Hastanesi Otoparkı', 'Şehzadeler', 'Turgut Özal Mahallesi, 43. Sokak, 45020 Şehzadeler/Manisa', 38.61247, 27.46134, 1580, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Manisa Celal Bayar Üniversitesi Muradiye Kampüsü Otoparkı', 'Yunusemre', 'Muradiye Mahallesi, Amfi tiyatro, 45140 Yunusemre/Manisa', 38.67900, 27.30879, 590, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Alaşehir Otogarı Otoparkı', 'Alaşehir', 'Barış Mahallesi, Gümrük, 45600 Alaşehir/Manisa', 38.35737, 28.53805, 170, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Akhisar Belediye Katlı Otoparkı', 'Akhisar', 'Hacıishak Mahallesi, 142 sk, 45200 Akhisar/Manisa', 38.91938, 27.84131, 220, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Manisa Adliyesi Otoparkı', 'Yunusemre', 'Uncubozköy Mahallesi, 5526. Sokak, 45030 Yunusemre/Manisa', 38.61225, 27.38267, 100, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Manisa Celal Bayar Üniversitesi Hafsa Sultan Eğitim ve Araştırma Hastanesi Servisleri Otoparkı', 'Yunusemre', 'Uncubozköy Mahallesi, Celal Bayar Ünv., 45030 Yunusemre/Manisa', 38.61009, 27.37785, 480, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Salihli Otogarı Otoparkı', 'Salihli', 'Gaziler Mahallesi, Uşak - İzmir Yolu, 45310 Salihli/Manisa', 38.48716, 28.13480, 130, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Manisa Tam Otomasyonlu Otoparkı', 'Şehzadeler', '1.Anafartalar Mahallesi, Belediye Caddesi, 45020 Şehzadeler/Manisa', 38.61547, 27.43120, 220, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Merkezefendi Devlet Hastanesi Otoparkı', 'Yunusemre', 'Merkez Efendi Mahallesi, Mimar Sinan Bulvarı, 45120 Yunusemre/Manisa', 38.61531, 27.40787, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Manisa Ruh Sağlığı ve Hastalıkları Hastanesi Otoparkı', 'Şehzadeler', 'Şehitler Mahallesi, Mehmetçik Caddesi No:28, 45020 Şehzadeler/Manisa', 38.61785, 27.44432, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 45000) + 1, 45, 'Demirci Devlet Hastanesi Otoparkı', 'Demirci', 'Dr. Mehmet Akarsu Mahallesi, Köprübaşı - Demirci Yolu, Demirci/Manisa', 39.02767, 28.64172, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 45
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş Necip Fazıl Şehir Hastanesi Otoparkı', 'Dulkadiroğlu', 'Karacasu Ferhuş Mahallesi, Kahramanmaraş - Gaziantep yolu, Dulkadiroğlu/Kahramanmaraş', 37.50297, 37.00434, 1280, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş Sütçü İmam Üniversitesi Avşar Kampüsü Otoparkı', 'Onikişubat', 'Üngüt Mahallesi, Batı Çevre Yolu Bulvarı, 46000 Onikişubat/Kahramanmaraş', 37.58855, 36.81891, 670, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş Otogarı Otoparkı', 'Onikişubat', 'Malik Ejder Mahallesi, Gazi Mustafa Kemal Bulvarı, 46100 Onikişubat/Kahramanmaraş', 37.55273, 36.92064, 130, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş Büyükşehir Belediyesi Otoparkı', 'Dulkadiroğlu', 'İsmet Paşa Mahallesi, Azerbaycan Bulvarı, 36002 Dulkadiroğlu/Kahramanmaraş', 37.57678, 36.92691, 50, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş Adliyesi Otoparkı', 'Onikişubat', 'Cumhuriyet Mahallesi, 14070, 46050 Onikişubat/Kahramanmaraş', 37.60044, 36.83739, 120, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Sütçü İmam Üniversitesi Tıp Fakültesi Otoparkı', 'Onikişubat', 'Batı Çevre Yolu Bulvarı, 46000 Onikişubat/Kahramanmaraş', 37.58787, 36.82617, 400, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş İstiklal Üniversitesi Karacasu Kampüsü Otoparkı', 'Dulkadiroğlu', 'Karacasu Ferhuş Mahallesi, Kahramanmaraş - Gaziantep yolu, 46080 Dulkadiroğlu/Kahramanmaraş', 37.51910, 36.99326, 580, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Elbistan Otogarı Otoparkı', 'Elbistan', 'Orhangazi Mahallesi, D330, 46300 Elbistan/Kahramanmaraş', 38.20716, 37.19557, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Onikişubat Belediyesi Otoparkı', 'Onikişubat', 'Cumhuriyet Mahallesi, 14070 No:134/A, 46050 Onikişubat/Kahramanmaraş', 37.60000, 36.84035, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Necip Fazıl Kısakürek Kadın Doğum ve Çocuk Hastanesi Otoparkı', 'Onikişubat', 'Mimar Sinan Mahallesi, Alaeddin Özdenören Caddesi, 46040 Onikişubat/Kahramanmaraş', 37.59405, 36.88344, 190, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş Devlet Hastanesi Otoparkı', 'Onikişubat', 'Mağralı Mahallesi, Kanuni Sultan Süleyman Cad., 36002 Onikişubat/Kahramanmaraş', 37.59379, 36.92274, 210, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 46000) + 1, 46, 'Kahramanmaraş Ağız ve Diş Sağlığı Hastanesi Otoparkı', 'Dulkadiroğlu', 'Yavuz Selim Mahallesi, 73051. Sokak, 46080 Dulkadiroğlu/Kahramanmaraş', 37.56647, 36.95102, 190, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 46
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Mardin Eğitim ve Araştırma Hastanesi Otoparkı', 'Artuklu', 'Yenişehir Mah., Diyarbakır-Mardin yolu, 47800 Artuklu/Mardin', 37.33727, 40.70648, 570, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Mardin Artuklu Üniversitesi Yeni Kampüsü Otoparkı', 'Artuklu', 'Çağlar, Diyarbakır-Mardin yolu, 47800 Artuklu/Mardin', 37.34747, 40.64484, 620, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Mardin Şehirler Arası Otogarı Otoparkı', 'Artuklu', 'Kayacan Mah., D955, 47060 Artuklu/Mardin', 37.32723, 40.75947, 180, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Mardin Prof. Dr. Aziz Sancar Havalimanı Otoparkı', 'Kızıltepe', 'Çınarcık, Mardin Caddesi, 47400 Kızıltepe/Mardin', 37.22248, 40.63051, 960, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Artuklu Belediyesi Otoparkı', 'Artuklu', '13 Mart Mahallesi, 4. Sokak, 47100 Artuklu/Mardin', 37.32141, 40.72528, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Mardin Büyükşehir Belediyesi Otoparkı', 'Artuklu', 'İstasyon Mah., Mardin-Kızıltepe yolu, 47800 Artuklu/Mardin', 37.28778, 40.70798, 80, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Kızıltepe Devlet Hastanesi Otoparkı', 'Kızıltepe', 'Yenikent Mahallesi, Mardin Caddesi, 47400 Kızıltepe/Mardin', 37.22675, 40.62524, 300, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Ömerli Devlet Hastanesi Otoparkı', 'Ömerli', 'Yeni Mahalle, Mardin-Midyat yolu, Ömerli/Mardin', 37.39937, 40.94385, 320, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Kızıltepe Otogar Otoparkı', 'Kızıltepe', 'Tepebaşı Mahallesi, Adnan Menderes Caddesi, 47400 Kızıltepe/Mardin', 37.18822, 40.59199, 240, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Mazıdağı İlçe Devlet Hastanesi Otoparkı', 'Mazıdağı', 'Gündoğan Mahallesi, Ürek Sokak, Mazıdağı/Mardin', 37.47263, 40.49645, 300, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 47000) + 1, 47, 'Mardin Yeni Adalet Sarayı Otoparkı', 'Artuklu', 'Yenişehir Mah., Diyarbakır-Mardin yolu, 47800 Artuklu/Mardin', 37.33472, 40.70159, 120, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 47
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Muğla Eğitim ve Araştırma Hastanesi Otoparkı', 'Menteşe', 'Kötekli Mahallesi, Muğla Fethiye Yolu, 48050 Menteşe/Muğla', 37.16555, 28.36623, 450, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Muğla Sıtkı Koçman Üniversitesi Otoparkı', 'Menteşe', 'Kötekli Mahallesi, Sıtkı Koçman Caddesi, 48000 Menteşe/Muğla', 37.16709, 28.37448, 590, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Marmaris Otogarı Otoparkı', 'Marmaris', 'Çamdibi Mahallesi, Mustafa Münir Elgin Bulvarı, 48706 Marmaris/Muğla', 36.86481, 28.27622, 140, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Dalaman Havalimanı Otoparkı', 'Dalaman', 'Merkez Mahallesi, Kenan Evren Bulvarı, 48770 Dalaman/Muğla', 36.71183, 28.78578, 1460, 'acik', 'otogar_havalimani', 10, 120, 160, 250, 400, 5000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Ortaca Belediyesi Otoparkı', 'Ortaca', 'Terzialiler Mahallesi, Atatürk Bulvarı No:105, 48600 Ortaca/Muğla', 36.83876, 28.76637, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Ortaca Adliyesi Otoparkı', 'Ortaca', 'Bahçelievler Mahallesi, Atatürk Bulvarı No:220, 48600 Ortaca/Muğla', 36.83351, 28.77478, 100, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Muğla Devlet Hastanesi Otoparkı', 'Menteşe', 'Orhaniye Mahallesi, Akasya Sokak, 48050 Menteşe/Muğla', 37.21296, 28.36945, 190, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Muğla Üniversitesi Sağlık Hizmetleri MYO Otoparkı', 'Marmaris', 'Çamdibi Mahallesi, D400, 48706 Marmaris/Muğla', 36.85641, 28.27026, 590, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'İçmeler Otogarı Otoparkı', 'Marmaris', 'İçmeler Mahallesi, Hürriyet Caddesi, 48720 Marmaris/Muğla', 36.80595, 28.22961, 140, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Marmaris Devlet Hastanesi Otoparkı', 'Marmaris', 'Beldibi Mahallesi, 2. Sokak No:20, 48700 Marmaris/Muğla', 36.87036, 28.26806, 210, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 48000) + 1, 48, 'Ortaca Devlet Hastanesi Otoparkı', 'Ortaca', 'Cumhuriyet Mahallesi, Hastane Cadde, 48600 Ortaca/Muğla', 36.85344, 28.75970, 230, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 48
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 49000) + 1, 49, 'Muş Devlet Hastanesi Otoparkı', 'Merkez', 'Yeni Mahallesi, Muş-Bitlis yolu, 49001 Merkez/Muş', 38.74395, 41.51909, 210, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 49
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 49000) + 1, 49, 'Muş Alparslan Üniversitesi Otoparkı', 'Merkez', 'Karşıyaka Mahallesi, 49-75, 49250 Merkez/Muş', 38.77169, 41.42439, 610, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 49
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 49000) + 1, 49, 'Muş Otogarı Otoparkı', 'Merkez', 'Karaköprü Mahallesi, Muş-Bingöl yolu, 49250 Merkez/Muş', 38.77774, 41.49879, 140, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 49
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 49000) + 1, 49, 'Muş Belediyesi Otoparkı', 'Merkez', 'Minare Mahallesi, Cezaevi Caddesi, 49001 Merkez/Muş', 38.73236, 41.48899, 60, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 49
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 50000) + 1, 50, 'Nevşehir Devlet Hastanesi Otoparkı', 'Merkez', '15 Temmuz, Kayseri-Nevşehir yolu, 50130 Merkez/Nevşehir', 38.65550, 34.72775, 230, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 50
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 50000) + 1, 50, 'Nevşehir Hacı Bektaş Veli Üniversitesi Otoparkı', 'Merkez', '2000 Evler, Kampüs İçi Yol, 50130 Merkez/Nevşehir', 38.67820, 34.73699, 630, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 50
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 50000) + 1, 50, 'Nevşehir Otogarı Otoparkı', 'Merkez', 'Bekdik Mahallesi, Aksaray-Nevşehir yolu, 50170 Merkez/Nevşehir', 38.58986, 34.67873, 160, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 50
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 50000) + 1, 50, 'Nevşehir Kapadokya Havalimanı Otoparkı', 'Gülşehir', 'Tuzköyü Mahallesi, Gülşehir havaalanı yolu, 50900 Gülşehir/Nevşehir', 38.77246, 34.52735, 550, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 50
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 50000) + 1, 50, 'Gülşehir İlçe Devlet Hastanesi Otoparkı', 'Gülşehir', 'Çalışanlar Mah., Şehit Er Duran Çekiç Caddesi, 50900 Gülşehir/Nevşehir', 38.74814, 34.62206, 330, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 50
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 50000) + 1, 50, 'Ürgüp Devlet Hastanesi Otoparkı', 'Ürgüp', 'Ürgüp-Kayseri yolu, 50400 Ürgüp/Nevşehir', 38.64921, 34.91988, 300, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 50
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 51000) + 1, 51, 'Niğde Ömer Halisdemir Üniversitesi Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Kumluca Mahallesi, Hastane içi Yollar, 51200 Merkez/Niğde', 37.96910, 34.64591, 500, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 51
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 51000) + 1, 51, 'Yeni Çarşı Kent Meydanı Otoparkı', 'Merkez', 'Kale Mahallesi, Eski Valikonağı Caddesi, 51100 Merkez/Niğde', 37.96784, 34.67511, 70, 'acik', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 51
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 51000) + 1, 51, 'Niğde Ömer Halisdemir Üniversitesi Otoparkı', 'Merkez', 'Fertek Mahallesi, Galip Bey Caddesi, 51200 Merkez/Niğde', 37.93826, 34.62387, 430, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 51
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 51000) + 1, 51, 'Niğde Otogarı Otoparkı', 'Merkez', 'Nar Mahallesi, Ulukışla - Niğde Yolu, 51100 Merkez/Niğde', 37.95759, 34.70139, 130, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 51
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 51000) + 1, 51, 'Niğde Belediyesi Otoparkı', 'Merkez', 'İnönü Mahallesi, Feridun Zeren Caddesi, 51100 Merkez/Niğde', 37.96990, 34.67466, 110, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 51
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 51000) + 1, 51, 'Niğde Devlet Hastanesi Ek Hizmet Binası Otoparkı', 'Merkez', 'Kumluca Mahallesi, Hastane Caddesi, 51200 Merkez/Niğde', 37.96804, 34.64483, 150, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 51
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Şehir Hastanesi Otoparkı', 'Altınordu', 'Akçatepe, Ordu Çevre Yolu, 52210 Altınordu/Ordu', 40.96866, 37.96848, 1680, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Üniversitesi Cumhuriyet Yerleşkesi Otoparkı', 'Altınordu', 'Cumhuriyet Mahallesi, 1358 Sokak, 52200 Altınordu/Ordu', 40.97412, 37.97067, 490, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Şehirlerarası Otobüs Terminali Otoparkı', 'Altınordu', 'Karşıyaka Mahallesi, 2068 Sokak, 52200 Altınordu/Ordu', 40.95927, 37.90362, 160, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Giresun Havalimanı Otoparkı', 'Gülyalı', 'Ürümbey Mahallesi, Ordu-Giresun yolu, 52010 Gülyalı/Ordu', 40.96717, 38.08630, 1230, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Büyükşehir Belediyesi Otoparkı', 'Altınordu', 'Şarkiye Mahallesi, Yükcülük Sokak, 52100 Altınordu/Ordu', 40.98555, 37.88059, 100, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Üniversitesi Eğitim Araştırma Hastanesi Otoparkı', 'Altınordu', 'Bucak Mahallesi, Nefsi Bucak Cadde, 52210 Altınordu/Ordu', 40.97631, 37.87559, 550, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Adalet Sarayı Otoparkı', 'Altınordu', 'Karşıyaka Mahallesi, Atatürk Bulvarı, 52200 Altınordu/Ordu', 40.97513, 37.91913, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Kadın Doğum ve Çocuk Hastalıkları Hastanesi Otoparkı', 'Altınordu', 'Bucak Mahallesi, İbni Sina Cadde, 52210 Altınordu/Ordu', 40.97755, 37.88382, 260, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Devlet Hastanesi Otoparkı', 'Altınordu', 'Şahincili Mahallesi, 2004 Sokak, 52200 Altınordu/Ordu', 40.97078, 37.88773, 210, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Gürgentepe Devlet Hastanesi Otoparkı', 'Gürgentepe', 'Göller Mahallesi, D855, 52610 Gürgentepe/Ordu', 40.78747, 37.60296, 190, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Ordu Büyükşehir Belediyesi Durugöl Yerleşkesi Otoparkı', 'Altınordu', 'Durugöl Mahallesi, Fazıl Sözer Cadde, 52200 Altınordu/Ordu', 40.97640, 37.92151, 140, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 52000) + 1, 52, 'Fatsa Devlet Hastanesi Otoparkı', 'Fatsa', 'Evkaf Mahallesi, Arslan Aydınlık Cd., 52400 Fatsa/Ordu', 41.03652, 37.47934, 350, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 52
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 53000) + 1, 53, 'Recep Tayyip Erdoğan Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'İslampaşa Mahallesi, Menderes Bulvarı , 53020 Merkez/Rize', 41.03741, 40.57113, 620, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 53
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 53000) + 1, 53, 'Recep Tayyip Erdoğan Üniversitesi Zihni Derin Yerleşkesi Otoparkı', 'Merkez', 'Fener Mahallesi, Atatürk Caddesi, 53020 Merkez/Rize', 41.03740, 40.49315, 400, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 53
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 53000) + 1, 53, 'Rize Otogar Otoparkı', 'Merkez', 'Reşadiye Mahallesi, Cumhuriyet Caddesi, 53020 Merkez/Rize', 41.03234, 40.51122, 130, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 53
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 53000) + 1, 53, 'Rize-Artvin Havalimanı Otoparkı', 'Pazar', 'İkiztepe, Havaalanı Caddesi, 53300 Pazar/Rize', 41.17933, 40.85024, 380, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 53
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 53000) + 1, 53, 'Rize Belediyesi Otoparkı', 'Merkez', 'Piriçelebi Mahallesi, Cumhuriyet Caddesi, 53020 Merkez/Rize', 41.02649, 40.51720, 80, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 53
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 53000) + 1, 53, 'Rize Devlet Hastanesi Otoparkı', 'Merkez', 'Eminettin Mahallesi, Atatürk Caddesi, 53020 Merkez/Rize', 41.02840, 40.51448, 340, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 53
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sakarya Şehir Hastanesi Otoparkı', 'Adapazarı', 'Karapınar Mahallesi, Sakarya Şehir Hastanesi Yolu, 54290 Adapazarı/Sakarya', 40.83732, 30.30181, 1580, 'kapali', 'hastane', 30, 35, 45, 55, 80, 0, 'gercek', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sakarya Üniversitesi Otoparkı', 'Serdivan', 'Esentepe Mahallesi, Kampüs İçi Yolu, 54050 Serdivan/Sakarya', 40.74213, 30.33101, 660, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sapanca Otobüs Terminali Otoparkı', 'Sapanca', 'Rüstempaşa Mahallesi, Açelya, 54600 Sapanca/Sakarya', 40.69160, 30.27385, 130, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Hendek Adliyesi Otoparkı', 'Hendek', 'Kemaliye Mahallesi, 54300 Hendek/Sakarya', 40.79437, 30.74165, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sakarya Eğitim ve Araştırma Hastanesi Otoparkı', 'Adapazarı', 'Şirinevler Mahallesi, Sağlık Caddesi No:195, 54200 Adapazarı/Sakarya', 40.75711, 30.38960, 520, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sakarya Uygulamalı Bilimler Üniversitesi Rektörlüğü Otoparkı', 'Serdivan', 'Esentepe Mahallesi, Kampüs İçi Yolu, 54050 Serdivan/Sakarya', 40.73966, 30.33282, 640, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Kocaali Otobüs Terminali Otoparkı', 'Kocaali', 'Yalı Mahallesi, Terminal İç Yolu, 54800 Kocaali/Sakarya', 41.07213, 30.85525, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sakarya Korucuk Eğitim ve Araştırma Hastanesi Otoparkı', 'Adapazarı', 'Korucuk Mahallesi, Hastane Caddesi, 54290 Adapazarı/Sakarya', 40.85064, 30.29146, 410, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sakarya Yenikent Devlet Hastanesi Otoparkı', 'Adapazarı', 'Karaman Mahallesi, M. Cahit Kıraç Caddesi, 54290 Adapazarı/Sakarya', 40.84945, 30.34615, 220, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 54000) + 1, 54, 'Sakarya Ağız ve Diş Sağlığı Hastanesi Otoparkı', 'Serdivan', 'Kemalpaşa Mahallesi, 96. Sokak No:4, 54050 Serdivan/Sakarya', 40.75923, 30.36001, 210, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 54
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Şehir Hastanesi Otoparkı', 'Canik', 'Atatürk, Atatürk Mahallesi yolu, 55050 Canik/Samsun', 41.24349, 36.32232, 1300, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Büyükşehir Belediyesi Mekanik Otoparkı', 'İlkadım', 'Çiftlik Mahallesi, Hakkı Bey Sokak, 55030 İlkadım/Samsun', 41.28400, 36.33457, 260, 'kapali', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Ondokuz Mayıs Üniversitesi Otoparkı', 'Atakum', 'İncesu, İncesu Caddesi, 55270 Atakum/Samsun', 41.36847, 36.19836, 520, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Otogar Otoparkı', 'İlkadım', 'Yeşilkent, Samsun Otogar, 55090 İlkadım/Samsun', 41.28720, 36.28964, 180, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Çarşamba Havalimanı Otoparkı', 'Çarşamba', 'Kurtuluş, Çarşamba Havaalanı Çevre Servis yolu, Çarşamba/Samsun', 41.25627, 36.56341, 880, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Adliye Sarayı Otoparkı', 'İlkadım', 'Kılıçdede Mahallesi, Muhittin Özkefeli Bulvarı, 55070 İlkadım/Samsun', 41.27863, 36.34845, 80, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'OMÜ Tıp Fakültesi Sağlık Merkezi Otoparkı', 'İlkadım', 'Kale Mahallesi, İstiklal Caddesi, 55030 İlkadım/Samsun', 41.28951, 36.33101, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Abdullahpaşa Meydanı Otoparkı', 'Çarşamba', 'Sarıcalı Mahallesi, Sera Sokak, 55500 Çarşamba/Samsun', 41.19758, 36.72302, 190, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Büyükşehir Belediyesi Otoparkı', 'İlkadım', 'Liman Mahallesi, Bafra Caddesi, 55030 İlkadım/Samsun', 41.30528, 36.33148, 100, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Eğitim ve Araştırma Hastanesi Kadın Doğum ve Çocuk Hastalıkları Ek Hizmet Binası Otoparkı', 'İlkadım', 'Adalet Mahallesi, Lise Caddesi, 55070 İlkadım/Samsun', 41.27753, 36.33584, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Üniversitesi Otoparkı', '19 Mayıs', 'İstiklal Mahallesi, Yaprak Sokak, 55060 19 Mayıs/Samsun', 41.51587, 36.11216, 610, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 55000) + 1, 55, 'Samsun Eğitim ve Araştırma Hastanesi Atakum Polikliniği Otoparkı', 'Atakum', 'Mimarsinan Mahallesi, 178. Sokak, 55060 Atakum/Samsun', 41.32731, 36.27537, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 55
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 56000) + 1, 56, 'Siirt Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Yeni Mahallesi, Güres Caddesi, 56100 Merkez/Siirt', 37.94122, 41.93754, 360, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 56
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 56000) + 1, 56, 'Siirt Üniversitesi Otoparkı', 'Merkez', 'Yeni Mahallesi, Güres Caddesi, 56100 Merkez/Siirt', 37.93615, 41.94069, 400, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 56
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 56000) + 1, 56, 'Siirt Otogarı Otoparkı', 'Merkez', 'Veysel Karani Mah., D370, 56100 Merkez/Siirt', 37.92216, 41.91558, 110, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 56
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 56000) + 1, 56, 'Siirt Havaalanı Otoparkı', 'Merkez', 'Pınarca, 56-77, Merkez/Siirt', 37.97617, 41.83757, 300, 'acik', 'otogar_havalimani', 15, 40, 50, 75, 125, 1500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 56
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 57000) + 1, 57, 'Sinop Atatürk Devlet Hastanesi Ek Hizmet Binası Otoparkı', 'Merkez', 'Yeni Mahallesi, Okulak Sk., 57000 Merkez/Sinop', 42.02311, 35.15710, 170, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 57
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 57000) + 1, 57, 'Gerze Liman Otoparkı', 'Gerze', 'Köşk, Zincirlikuyu Caddesi, 57600 Gerze/Sinop', 41.80165, 35.20221, 210, 'acik', 'carsi', 15, 40, 55, 85, 125, 1250, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 57
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 57000) + 1, 57, 'Sinop Üniversitesi Otoparkı', 'Merkez', 'Osmaniye, D010-13, 57002 Merkez/Sinop', 42.00967, 35.07241, 450, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 57
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 57000) + 1, 57, 'Sinop Havaalanı Otoparkı', 'Merkez', 'Bostancılı Mahallesi, havaalanı yolu, 57002 Merkez/Sinop', 42.01808, 35.07571, 470, 'acik', 'otogar_havalimani', 15, 40, 50, 75, 125, 1500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 57
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 58000) + 1, 58, 'Sivas Cumhuriyet Üniversitesi Hastanesi Otoparkı', 'Merkez', 'Yenişehir Mahallesi, Cumhuriyet Üniversitesi Yerleşkesi Sokak, 58050 Merkez/Sivas', 39.70954, 37.03003, 450, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 58
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 58000) + 1, 58, 'Sivas Namoğlu Otoparkı', 'Merkez', 'Sularbaşı Mahallesi, Kızılay Sokak, 58040 Merkez/Sivas', 39.75132, 37.01681, 230, 'acik', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 58
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 58000) + 1, 58, 'Sivas Bilim ve Teknoloji Üniversitesi Otoparkı', 'Merkez', 'Gültepe Mahallesi, Mecnun Otyakmaz Caddesi, 58010 Merkez/Sivas', 39.72565, 36.98872, 640, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 58
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 58000) + 1, 58, 'Sivas Otogarı Otoparkı', 'Merkez', 'Yenişehir Mahallesi, Otobüs Çıkışı, 58050 Merkez/Sivas', 39.73357, 37.01664, 130, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 58
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 58000) + 1, 58, 'Sivas Nuri Demirağ Havalimanı Otoparkı', 'Merkez', 'Sivas Nuri Demirağ Havalimanı İç Yolu, Merkez/Sivas', 39.81344, 36.90526, 500, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 58
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 58000) + 1, 58, 'Sivas Devlet Hastanesi Otoparkı', 'Merkez', 'Örtülüpınar Mahallesi, İnönü Bulvarı, 58030 Merkez/Sivas', 39.74454, 37.01186, 350, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 58
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Tekirdağ Doktor İsmail Fehmi Cumalıoğlu Şehir Hastanesi Otoparkı', 'Süleymanpaşa', 'İstiklal Mahallesi, Yemen Sokak No:13, 59200 Süleymanpaşa/Tekirdağ', 41.00732, 27.52523, 1720, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Tekirdağ Namık Kemal Üniversitesi Otoparkı', 'Süleymanpaşa', 'Namık Kemal Mahallesi, Kampüs Caddesi, 59010 Süleymanpaşa/Tekirdağ', 40.99524, 27.58959, 590, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Çorlu Otogarı Otoparkı', 'Çorlu', 'Şeyhsinan Mahallesi, Kumyol Caddesi, 59860 Çorlu/Tekirdağ', 41.16097, 27.79220, 170, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Tekirdağ Çorlu Atatürk Havalimanı Otoparkı', 'Çorlu', 'Seymen Mahallesi, Havaalanı Caddesi No:27, 59850 Çorlu/Tekirdağ', 41.14306, 27.91261, 380, 'acik', 'otogar_havalimani', 10, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Saray Adliyesi Otoparkı', 'Saray', 'Yeni Mahalle Mahallesi, Başkatip Sokak, 59600 Saray/Tekirdağ', 41.44274, 27.92363, 140, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Saray Belediyesi Otogarı Otoparkı', 'Saray', 'Ayaspaşa Mahallesi, Nazırlar Caddesi, 59600 Saray/Tekirdağ', 41.44086, 27.92183, 150, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Tekirdağ Namık Kemal Üniversitesi Hastanesi Otoparkı', 'Süleymanpaşa', 'Namık Kemal Mahallesi, Tekirdağ Namık Kemal Üniversitesi Hastanesi Otoparkı, 59010 Süleymanpaşa/Tekirdağ', 40.99679, 27.58732, 440, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Tekirdağ Devlet Hastanesi Otoparkı', 'Süleymanpaşa', 'Vatan Mahallesi, Girdap Sokak, 59100 Süleymanpaşa/Tekirdağ', 40.96747, 27.50157, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 59000) + 1, 59, 'Çorlu Devlet Hastanesi Otoparkı', 'Çorlu', 'Zafer Mahallesi, Bülent Ecevit Bulvarı, 56860 Çorlu/Tekirdağ', 41.14142, 27.84039, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 59
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 60000) + 1, 60, 'Dr. Cevder Aykan Ruh Sağlığı ve Hastalıkları Hastanesi Otoparkı', 'Merkez', 'Mahmutpaşa, Behzat Bulvarı, 60100 Merkez/Tokat', 40.30272, 36.55434, 170, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 60
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 60000) + 1, 60, 'Tokat Gaziosmanpaşa Üniversitesi Otoparkı', 'Merkez', 'Taşlıçiftlik Köyü, Kampüs Kümeevleri Sokağı, Merkez/Tokat', 40.32810, 36.48100, 540, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 60
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 60000) + 1, 60, 'Tokat Otogarı Otoparkı', 'Merkez', 'Oğulbey, Tokat-Ünye yolu, 60100 Merkez/Tokat', 40.32838, 36.55939, 160, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 60
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 60000) + 1, 60, 'Tokat Havalimanı Otoparkı', 'Merkez', 'Çerçi, Tokat-Turhal yolu, 60010 Merkez/Tokat', 40.32226, 36.38856, 450, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 60
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 60000) + 1, 60, 'Eski Tokat Belediyesi Otoparkı', 'Merkez', 'Alipaşa Mahallesi, Gaziosmanpaşa Bulvarı, 60100 Merkez/Tokat', 40.31374, 36.55064, 70, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 60
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 60000) + 1, 60, 'Tokat Devlet Hastanesi Otoparkı', 'Merkez', 'Oğulbey Mahallesi, Mustafa Satan Cd., 60100 Merkez/Tokat', 40.32735, 36.56344, 160, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 60
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Kanuni Eğitim ve Araştırma Hastanesi - Numune Kampüsü Otoparkı', 'Ortahisar', 'İnönü Mahallesi, Kahramanmaraş Caddesi, 61060 Ortahisar/Trabzon', 41.00535, 39.70690, 610, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Köşk Otoparkı', 'Ortahisar', 'Cumhuriyet Mahallesi, Yavuz Selim Bulvarı, 61050 Ortahisar/Trabzon', 41.00377, 39.72558, 120, 'acik', 'carsi', 15, 80, 110, 170, 250, 2500, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Karadeniz Teknik Üniversitesi Otoparkı', 'Ortahisar', 'Üniversite Mahallesi, Farabi Caddesi, 61080 Ortahisar/Trabzon', 40.99365, 39.77122, 530, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Şehirler Arası Otobüs Terminali Otoparkı', 'Ortahisar', 'Sanayi Mahallesi, Anadolu 10 Nolu Sokak, 61117 Ortahisar/Trabzon', 40.99058, 39.75020, 180, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Uluslararası Havalimanı Otoparkı', 'Ortahisar', 'Konaklar Mahallesi, Alper Sokak, 61080 Ortahisar/Trabzon', 40.99443, 39.79022, 860, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Ortahisar Belediyesi Otoparkı', 'Ortahisar', 'Pazarkapı Mahallesi, Kahramanmaraş Caddesi, 61110 Ortahisar/Trabzon', 41.00678, 39.71908, 130, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Ahi Evren Göğüs Kalp Damar Cerrahisi Eğitim ve Araştırma Hastanesi Otoparkı', 'Ortahisar', 'Çamlık, Vatan Caddesi, 61060 Ortahisar/Trabzon', 40.98733, 39.69794, 520, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Büyükşehir Belediyesi Otoparkı', 'Ortahisar', 'Gülbaharhatun Mahallesi, Şenol Güneş Caddesi, 61030 Ortahisar/Trabzon', 41.00606, 39.71608, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Kanuni Eğitim ve Araştırma Hastanesi - Kaşüstü Kampüsü Otoparkı', 'Yomra', 'Kaşüstü, Okullar Caddesi , 61250 Yomra/Trabzon', 40.95527, 39.82002, 560, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Üniversitesi Fatih Eğitim Kampüsü Otoparkı', 'Akçaabat', 'Söğütlü Mahallesi, Söğüt Sokak, 61310 Akçaabat/Trabzon', 41.00964, 39.60850, 560, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Trabzon Fatih Devlet Hastanesi Otoparkı', 'Ortahisar', 'İnönü Mahallesi, Şh.Tğm.Yılmaz Erdemir Sokak, 61060 Ortahisar/Trabzon', 41.00087, 39.70186, 240, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 61000) + 1, 61, 'Akçaabat Otobüs Terminali Otoparkı', 'Akçaabat', 'Yaylacık, Adnan Menderes Bulvarı, 61300 Akçaabat/Trabzon', 41.02461, 39.56707, 170, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 61
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 62000) + 1, 62, 'Tunceli Devlet Hastanesi Otoparkı', 'Merkez', 'Cumhuriyet Mahallesi, Tunceli Elazığ Yolu, 62000 Tunceli Merkez/Tunceli', 39.09261, 39.53475, 170, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 62
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 62000) + 1, 62, 'Munzur Üniversitesi Otoparkı', 'Merkez', 'Aktuluk Mahallesi, D885, 62000 Tunceli Merkez/Tunceli', 39.04485, 39.51229, 540, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 62
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 62000) + 1, 62, 'Tunceli Otogarı Otoparkı', 'Merkez', 'Alibaba Mahallesi, Hastane Önü Caddesi, 62000 Tunceli Merkez/Tunceli', 39.10825, 39.54586, 160, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 62
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 62000) + 1, 62, 'Pertek İlçe Devlet Hastanesi Otoparkı', 'Pertek', 'İstiklal Mahallesi, Atatürk Caddesi, 62500 Pertek/Tunceli', 38.86828, 39.32502, 170, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 62
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Şanlıurfa Şehir Hastanesi Otoparkı', 'Haliliye', 'Karşıyaka Mahallesi, Karaköprü Bulvarı, 63040 Haliliye/Şanlıurfa', 37.17379, 38.83192, 1450, 'kapali', 'hastane', 30, 35, 45, 60, 90, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Harran Üniversitesi Eyyübiye Kampüsü Otoparkı', 'Eyyübiye', 'Asya Mahallesi, 15 Temmuz Demokrasi Bulvarı, 63200 Eyyübiye/Şanlıurfa', 37.11998, 38.82039, 670, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Şanlıurfa Otogarı Otoparkı', 'Karaköprü', 'Esentepe Mahallesi, Otobüs Girişi, 63000 Karaköprü/Şanlıurfa', 37.18638, 38.80451, 240, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Şanlıurfa GAP Havalimanı Otoparkı', 'Karaköprü', 'Gölgen, Diyarbakır-Şanlıurfa yolu, Karaköprü/Şanlıurfa', 37.44752, 38.90178, 730, 'acik', 'otogar_havalimani', 15, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Şanlıurfa Adliye Otoparkı', 'Haliliye', 'Paşabağı Mahallesi, Cumhuriyet Caddesi, 63100 Haliliye/Şanlıurfa', 37.15986, 38.80290, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Mehmet Akif İnan Eğitim ve Araştırma Hastanesi Haliliye Ek Binası Otoparkı', 'Haliliye', 'İmam Bakır Mahallesi, Recep Tayyip Erdoğan Bulvarı, 63040 Haliliye/Şanlıurfa', 37.16278, 38.81721, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Mehmet Akif İnan Eğitim ve Araştırma Hastanesi Otoparkı', 'Haliliye', 'Ertuğrul Gazi Mahallesi, Karaköprü Bulvarı, 63000 Haliliye/Şanlıurfa', 37.18361, 38.81265, 610, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Harran Üniversitesi Hastanesi Otoparkı', 'Haliliye', 'Gülveren Mahallesi, Öğrenci Yaşam Merkezi Caddesi, 63290 Haliliye/Şanlıurfa', 37.16921, 38.99049, 480, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Viranşehir Şehirlerarası Otobüs Terminali Otoparkı', 'Viranşehir', 'Emiroğlu Mahallesi, Şanlıurfa-Mardin yolu, Viranşehir/Şanlıurfa', 37.22836, 39.79609, 220, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Balıklıgöl Devlet Hastanesi Otoparkı', 'Eyyübiye', 'Akşemsettin Mahallesi, Gaziantep-Urfa yolu, 63210 Eyyübiye/Şanlıurfa', 37.15523, 38.77536, 310, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 63000) + 1, 63, 'Bozova Devlet Hastanesi Otoparkı', 'Bozova', 'Yeşilova Mahallesi, Şanlıurfa-Adıyaman Yolu, 63850 Bozova/Şanlıurfa', 37.36126, 38.51438, 330, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 63
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Uşak Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Fevzi Çakmak Mahallesi, Denizli Caddesi, 64300 Merkez/Uşak', 38.67610, 29.45005, 500, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Uşak Üniversitesi 1 Eylül Yerleşkesi Otoparkı', 'Merkez', 'Hacıkadem Mahallesi, Uşak Üniversitesi 1 Eylül Yerleşkesi, Merkez/Uşak', 38.67282, 29.32850, 580, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Uşak Otogarı Otoparkı', 'Merkez', 'Kemalöz Mahallesi, 1. Site Sokak, 64200 Merkez/Uşak', 38.67436, 29.39113, 140, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Uşak Havalimanı Otoparkı', 'Merkez', 'Elmalıdere Mahallesi, Fatih Sultan Mehmet Caddesi, 64400 Merkez/Uşak', 38.68477, 29.46821, 420, 'acik', 'otogar_havalimani', 10, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Uşak Belediyesi Otoparkı', 'Merkez', 'İslice Mahallesi, Cumhuriyet Caddesi, 64400 Merkez/Uşak', 38.68005, 29.40529, 220, 'acik', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Uşak Belediyesi Sağlıklı Yaşam ve Eğitim Merkezi Otoparkı', 'Merkez', 'Kemalöz Mahallesi, Yeşilköy Caddesi, 64200 Merkez/Uşak', 38.66761, 29.38695, 60, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Uşak Adliyesi Otoparkı', 'Merkez', 'Fevzi Çakmak Mahallesi, İstiklal Caddesi No:85, 64300 Merkez/Uşak', 38.67749, 29.45425, 130, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 64000) + 1, 64, 'Banaz Devlet Hastanesi Otoparkı', 'Banaz', 'Kuşdemir Mahallesi, Kaya sokak, 64500 Banaz/Uşak', 38.73761, 29.73995, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 64
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Van Bölge Eğitim ve Araştırma Hastanesi Otoparkı', 'Edremit', 'Süphan Mahallesi, Ipek Yolu, 65300 Edremit/Van', 38.46107, 43.34270, 390, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Yüzüncü Yıl Üniversitesi Zeve Yerleşkesi Otoparkı', 'Tuşba', 'Şemsibey Mahallesi, Van-Ağrı yolu, 65040 Tuşba/Van', 38.57357, 43.29070, 600, 'acik', 'universite', 0, 20, 30, 40, 60, 500, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Van Şehirlerarası Otobüs Terminali Otoparkı', 'Tuşba', 'İstasyon Mahallesi, Van-Saray Yolu, 65210 Tuşba/Van', 38.51368, 43.37742, 160, 'acik', 'otogar_havalimani', 15, 60, 80, 120, 200, 2000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Van Ferit Melen Havalimanı Otoparkı', 'Edremit', 'Eminpaşa Mahallesi, İpek Yolu, 65300 Edremit/Van', 38.46819, 43.33129, 530, 'acik', 'otogar_havalimani', 10, 80, 100, 150, 250, 3000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Van Büyükşehir Belediyesi Otoparkı', 'İpekyolu', 'Seyit Fehim Arvasi Mahallesi, Özdemir 1 Sokak, 65030 İpekyolu/Van', 38.49016, 43.40385, 60, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Çatak Adliyesi Otoparkı', 'Çatak', 'Cumhuriyet Mahallesi, Atatürk Caddesi, 65870 Çatak/Van', 38.00748, 43.06057, 120, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Çaldıran Devlet Hastanesi Otoparkı', 'Çaldıran', 'Yavuz Selim Mah., Van Iğdır Yolu, 65970 Çaldıran/Van', 39.13950, 43.92504, 220, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Tuşba Belediyesi Otoparkı', 'Tuşba', 'Abdurrahman Gazi Mahallesi, D975, 65040 Tuşba/Van', 38.51879, 43.36322, 70, 'acik', 'is_merkezi', 30, 50, 70, 100, 150, 1500, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Gevaş İlçe Devlet Hastanesi Otoparkı', 'Gevaş', 'Karşıyaka Mahallesi, 100. Yıl Caddesi, Gevaş/Van', 38.30741, 43.11022, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Erciş Devlet Hastanesi Otoparkı', 'Erciş', 'Çınarlı Mahallesi, Çınarlı Caddesi, Erciş/Van', 39.01788, 43.35083, 180, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 65000) + 1, 65, 'Muradiye Devlet Hastanesi Otoparkı', 'Muradiye', 'Yavuzselim Mahallesi, 154. Sokak, Muradiye/Van', 38.98997, 43.75952, 200, 'acik', 'hastane', 30, 30, 40, 50, 70, 800, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 65
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 66000) + 1, 66, 'Yozgat Şehir Hastanesi Otoparkı', 'Merkez', 'Bahçeşehir, Tedaş Yolu, 66100 Merkez/Yozgat', 39.83035, 34.84694, 1540, 'kapali', 'hastane', 30, 25, 30, 40, 65, 700, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 66
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 66000) + 1, 66, 'Yozgat Bozok Üniversitesi Erdoğan Akdağ Yerleşkesi Otoparkı', 'Merkez', 'Çapanoğlu, Cemil Çiçek Bulvarı, 66000 Merkez/Yozgat', 39.77506, 34.79708, 440, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 66
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 66000) + 1, 66, 'Yozgat Şehirlerarası Otobüs Terminali Otoparkı', 'Merkez', 'Bahçeşehir, Adnan Menderes Bulvarı, 66100 Merkez/Yozgat', 39.82386, 34.81685, 100, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 66
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 66000) + 1, 66, 'Boğazlıyan Adalet Sarayı Otoparkı', 'Boğazlıyan', 'Yukarı Mahalle, Ali İhsan Kadıoğlu Caddesi, 66400 Boğazlıyan/Yozgat', 39.19413, 35.24273, 50, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 66
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 66000) + 1, 66, 'Bozok Üniversitesi Araştırma ve Uygulama Hastanesi Otoparkı', 'Merkez', 'Medrese Mahallesi, Adnan Menderes Bulvarı, 66100 Merkez/Yozgat', 39.81794, 34.79615, 440, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 66
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 67000) + 1, 67, 'Zonguldak Atatürk Devlet Hastanesi Otoparkı', 'Merkez', 'Yayla Mahallesi, Kapuz Caddesi, 67030 Merkez/Zonguldak', 41.45995, 31.79374, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 67
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 67000) + 1, 67, 'Zonguldak Katlı Otoparkı', 'Merkez', 'On Temmuz Mahallesi, Belediye Bulvarı, 67030 Merkez/Zonguldak', 41.45025, 31.78977, 310, 'kapali', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 67
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 67000) + 1, 67, 'Zonguldak Otogarı Otoparkı', 'Merkez', 'Bahçelievler Mahallesi, Mehtap Sokak, 67100 Merkez/Zonguldak', 41.45317, 31.77724, 140, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 67
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 67000) + 1, 67, 'Kdz. Ereğli Adalet Sarayı Otoparkı', 'Ereğli', 'Süleymanlar Mahallesi, Hastane Caddesi, 67300 Ereğli/Zonguldak', 41.29146, 31.40753, 90, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 67
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 67000) + 1, 67, 'Zonguldak Bülent Ecevit Üniversitesi Tıp Fakültesi Hastanesi Otoparkı', 'Kozlu', 'Esenköy, Acil Servis Yolu, 67600 Kozlu/Zonguldak', 41.41501, 31.70438, 650, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 67
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 67000) + 1, 67, 'Zonguldak Bülent Ecevit Üniversitesi Çaycuma Kampüsü Otoparkı', 'Çaycuma', 'Kayıkçılar, Zonguldak - Çaycuma Yolu, 67900 Çaycuma/Zonguldak', 41.38500, 32.08683, 660, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 67
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 68000) + 1, 68, 'Aksaray Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Tacin, Tacin Caddesi, 68000 Merkez/Aksaray', 38.37355, 33.98377, 450, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 68
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 68000) + 1, 68, 'Aksaray Üniversitesi Otoparkı', 'Merkez', 'Aratol İstiklal, Ankara - Adana Yolu, 68000 Merkez/Aksaray', 38.33129, 33.99242, 420, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 68
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 68000) + 1, 68, 'Aksaray Şehirlerarası Otobüs Terminali Otoparkı', 'Merkez', 'Hacılar Harmanı, Ankara - Adana Yolu, 68000 Merkez/Aksaray', 38.35855, 33.98445, 120, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 68
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 68000) + 1, 68, 'Aksaray Belediyesi Otoparkı', 'Merkez', 'Minarecik Mahallesi, Vehbibey Caddesi, 68200 Merkez/Aksaray', 38.37327, 34.02767, 60, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 68
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 68000) + 1, 68, 'Ortaköy Devlet Hastanesi Otoparkı', 'Ortaköy', 'Gökler Yaylası, Eski Aksaray - Kırşehir Yolu, Ortaköy/Aksaray', 38.75552, 34.07050, 230, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 68
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 69000) + 1, 69, 'Bayburt Devlet Hastanesi Otoparkı', 'Merkez', 'Şingah, Bayburt - Erzurum Yolu, 69000 Merkez/Bayburt', 40.25916, 40.20978, 140, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 69
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 69000) + 1, 69, 'Bayburt Üniversitesi Dede Korkut Kampüsü Otoparkı', 'Merkez', 'Zahit, Muteber Sokak, 69000 Merkez/Bayburt', 40.25056, 40.23058, 520, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 69
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 69000) + 1, 69, 'Bayburt Otogarı Otoparkı', 'Merkez', 'Şingah Mahallesi, Bayburt - Gümüşhane Yolu, 69000 Merkez/Bayburt', 40.26285, 40.20671, 120, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 69
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 69000) + 1, 69, 'Bayburt Belediye Binası Otoparkı', 'Merkez', 'Tuzcuzade, Cumhuriyet Caddesi, 69000 Merkez/Bayburt', 40.25904, 40.22693, 70, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 69
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 70000) + 1, 70, 'Karaman Devlet Hastanesi Ek Binası Otoparkı', 'Merkez', 'Valide Sultan Mahallesi, Atatürk Caddesi, 70100 Merkez/Karaman', 37.19355, 33.22416, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 70
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 70000) + 1, 70, 'Karaman Katlı Otoparkı', 'Merkez', 'Fenari Mahallesi, Molla Fenari Mahallesi, 70100 Merkez/Karaman', 37.18485, 33.21868, 210, 'kapali', 'carsi', 15, 40, 55, 85, 125, 1250, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 70
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 70000) + 1, 70, 'Karamanoğlu Mehmetbey Üniversitesi Yunus Emre Yerleşkesi Otoparkı', 'Merkez', 'Tabduk Emre Mahallesi, İbrahim Öktem Caddesi, 70100 Merkez/Karaman', 37.17265, 33.25534, 530, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 70
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 70000) + 1, 70, 'Karaman Otogar Otoparkı', 'Merkez', 'Alacasuluk Mahallesi, Atatürk Caddesi, 70100 Merkez/Karaman', 37.18376, 33.19365, 100, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 70
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 71000) + 1, 71, 'Kırıkkale Üniversitesi Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı', 'Merkez', 'Fabrikalar Mahallesi, Kayseri Yolu Caddesi, 71010 Merkez/Kırıkkale', 39.81701, 33.49617, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 71
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 71000) + 1, 71, 'Kırıkkale Üniversitesi Kampüsü Otoparkı', 'Yahşihan', 'Doğanlık, Kırıkkale Çevre Yolu, 71450 Yahşihan/Kırıkkale', 39.87674, 33.45037, 590, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 71
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 71000) + 1, 71, 'Kırıkkale Şehirler Arası Otobüs Terminali Otoparkı', 'Merkez', 'Çalılıöz Mahallesi, Kayseri-Kırıkkale yolu, 71100 Merkez/Kırıkkale', 39.85636, 33.48442, 140, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 71
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 71000) + 1, 71, 'Kırıkkale Adliye Otoparkı', 'Merkez', 'Fabrikalar Mahallesi, Sağlık Caddesi, 71100 Merkez/Kırıkkale', 39.84019, 33.49959, 60, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 71
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 71000) + 1, 71, 'Kırıkkale Üniversitesi Hastanesi Otoparkı', 'Yahşihan', 'Hacıbey, Kırıkkale Çevre Yolu, 71450 Yahşihan/Kırıkkale', 39.87119, 33.45215, 400, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 71
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 71000) + 1, 71, 'Keskin İlçe Devlet Hastanesi Otoparkı', 'Keskin', 'Altıntaş Mahallesi, Kayseri-Kırıkkale yolu, 71860 Keskin/Kırıkkale', 39.67771, 33.60013, 180, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 71
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 72000) + 1, 72, 'Batman Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Belde Mahallesi, Fırat Caddesi, 72100 Merkez/Batman', 37.91255, 41.13764, 480, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 72
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 72000) + 1, 72, 'Batman Çok Katlı Otoparkı', 'Merkez', 'Meydan Mahallesi, Cumhuriyet Bulvarı, 72040 Merkez/Batman', 37.88084, 41.12656, 390, 'kapali', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 72
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 72000) + 1, 72, 'Batman Üniversitesi Merkez Yerleşkesi Otoparkı', 'Merkez', 'Kültür Mahallesi, 2606/A. Sokak, 72060 Merkez/Batman', 37.90415, 41.12954, 470, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 72
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 72000) + 1, 72, 'Batman İlçe Otogarı Otoparkı', 'Merkez', 'Pazaryeri Mahallesi, 2739. Sokak, 72050 Merkez/Batman', 37.90434, 41.11523, 150, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 72
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 72000) + 1, 72, 'Batman Havalimanı Otoparkı', 'Merkez', 'Gültepe Mahallesi, Albert Einstein Sokağı, 72000 Merkez/Batman', 37.92796, 41.11937, 420, 'acik', 'otogar_havalimani', 15, 55, 70, 105, 175, 2100, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 72
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 72000) + 1, 72, 'Batman Belediyesi Otoparkı', 'Merkez', 'Şirinevler Mahallesi, Atatürk Bulvarı, 72000 Merkez/Batman', 37.88150, 41.12826, 120, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 72
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 73000) + 1, 73, 'Şırnak Devlet Hastanesi Otoparkı', 'Merkez', 'Yeni Mah., Şırnak-Mardin yolu, 73000 Merkez/Şırnak', 37.51746, 42.44139, 190, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 73
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 73000) + 1, 73, 'Şırnak Üniversitesi Otoparkı', 'Merkez', 'Araç Muayene - Otogar - Üniversite Yan Yolu, 73000 Merkez/Şırnak', 37.50257, 42.42654, 530, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 73
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 73000) + 1, 73, 'Şırnak Şehirlerarası Otobüs Terminali Otoparkı', 'Merkez', 'Araç Muayene - Otogar - Üniversite Yan Yolu, 73000 Merkez/Şırnak', 37.50179, 42.41744, 110, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 73
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 73000) + 1, 73, 'Şırnak Şerafettin Elçi Havalimanı Otoparkı', 'İdil', 'Sırtköy, Cizre-Midyat yolu, İdil/Şırnak', 37.36455, 42.05571, 260, 'acik', 'otogar_havalimani', 15, 40, 50, 75, 125, 1500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 73
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 74000) + 1, 74, 'Bartın Devlet Hastanesi Otoparkı', 'Merkez', 'Şiremir Çavuş, Bartın-Zonguldak yolu, 74200 Merkez/Bartın', 41.61189, 32.31929, 160, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 74
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 74000) + 1, 74, 'Bartın Üniversitesi Otoparkı', 'Merkez', 'Marangeli, Bartın-Zonguldak yolu, Merkez/Bartın', 41.55155, 32.28117, 530, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 74
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 74000) + 1, 74, 'Bartın Şehirlerarası Otobüs Terminali Otoparkı', 'Merkez', 'Gecen, 74-50, Merkez/Bartın', 41.57508, 32.32589, 80, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 74
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 74000) + 1, 74, 'Bartın Adliyesi Otoparkı', 'Merkez', 'Esentepe, D755, 74200 Merkez/Bartın', 41.63045, 32.32773, 60, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 74
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 75000) + 1, 75, 'Ardahan Devlet Hastanesi Otoparkı', 'Merkez', 'İnönü Mahallesi, Ardahan - Erzurum Yolu, 75000 Merkez/Ardahan', 41.09242, 42.67144, 230, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 75
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 75000) + 1, 75, 'Ardahan Üniversitesi Yenisey Kampüsü Otoparkı', 'Merkez', 'Çamlıçatak Mahallesi, Ardahan Çevre Yolu, Merkez/Ardahan', 41.13243, 42.78093, 640, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 75
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 75000) + 1, 75, 'Çıldır Otogarı Otoparkı', 'Çıldır', 'Yıldırımtepe Mahallesi, Çıldır - Aktaş Sınır Kapısı Yolu, Çıldır/Ardahan', 41.12461, 43.13743, 160, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 75
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 75000) + 1, 75, 'Posof Devlet Hastanesi Otoparkı', 'Posof', 'Asmakonak Mahallesi, Ardahan Caddesi, 75800 Posof/Ardahan', 41.50359, 42.72856, 190, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 75
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 76000) + 1, 76, 'Iğdır Üniversitesi Ağız ve Diş Sağlığı Merkezi Otoparkı', 'Merkez', 'Suveren Mahallesi, Iğdır Üniversitesi İç Yolu, Merkez/Iğdır', 39.81053, 44.07822, 150, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 76
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 76000) + 1, 76, 'Iğdır Üniversitesi Bülent Yurtseven Yerleşkesi Otoparkı', 'Merkez', 'Suveren Mahallesi, Iğdır Üniversitesi İç Yolu, Merkez/Iğdır', 39.80710, 44.08190, 580, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 76
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 76000) + 1, 76, 'Iğdır Otogarı Otoparkı', 'Merkez', 'Karakoyunlu - Iğdır Yolu, Merkez/Iğdır', 39.93873, 44.08467, 160, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 76
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 76000) + 1, 76, 'Iğdır Şehit Bülent Aydın Havalimanı Otoparkı', 'Merkez', 'Küllük Mahallesi, 76-76, Merkez/Iğdır', 39.97341, 43.88398, 400, 'acik', 'otogar_havalimani', 10, 40, 50, 75, 125, 1500, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 76
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 77000) + 1, 77, 'Yalova Eğitim ve Araştırma Hastanesi Otoparkı', 'Merkez', 'Bağlarbaşı Mahallesi, 162.1 sokak No:32, 77200 Merkez/Yalova', 40.63204, 29.26598, 470, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 77
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 77000) + 1, 77, 'Yalova Üniversitesi Merkez Yerleşkesi Otoparkı', 'Merkez', 'Bahçelievler Mahallesi, Yalova-Armutlu Yolu, 77200 Merkez/Yalova', 40.65254, 29.21731, 520, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 77
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 77000) + 1, 77, 'Armutlu Belediyesi Otogarı Otoparkı', 'Armutlu', 'Armutlu Meydanı Caddesi, 77500 Armutlu/Yalova', 40.51839, 28.82775, 150, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 77
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 77000) + 1, 77, 'Armutlu İlçe Devlet Hastanesi Otoparkı', 'Armutlu', 'Hastane Caddesi, Armutlu/Yalova', 40.52664, 28.82760, 230, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 77
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 78000) + 1, 78, 'Safranbolu Devlet Hastanesi Otoparkı', 'Safranbolu', 'Atatürk, 78-04, 78600 Safranbolu/Karabük', 41.25275, 32.68508, 340, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 78
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 78000) + 1, 78, 'Karabük Üniversitesi Otoparkı', 'Merkez', 'Kılavuzlar Mahallesi, Karabük Üniversitesi, 78020 Merkez/Karabük', 41.20740, 32.65642, 480, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 78
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 78000) + 1, 78, 'Karabük Otogarı Otoparkı', 'Merkez', 'Ergenekon Mahallesi, Atatürk Bulvarı, 78200 Merkez/Karabük', 41.19640, 32.62525, 130, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 78
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 78000) + 1, 78, 'Safranbolu Belediyesi Otoparkı', 'Safranbolu', '5000 Evler Bahçelievler Mahallesi, 78-04, 78020 Safranbolu/Karabük', 41.24961, 32.68258, 90, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 78
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 78000) + 1, 78, 'Eskipazar Devlet Hastanesi Otoparkı', 'Eskipazar', 'Mermer Mah., Alpaslan Türkeş Bulvarı, Eskipazar/Karabük', 40.96138, 32.55016, 150, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 78
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 78000) + 1, 78, 'Eskipazar Belediyesi Otoparkı', 'Eskipazar', 'Merkez Mahallesi, Bahçelievler Caddesi, Eskipazar/Karabük', 40.94246, 32.53112, 90, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 78
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 79000) + 1, 79, 'Kilis Devlet Hastanesi Otoparkı', 'Merkez', 'Mehmet Abdi Bulut Mahallesi, Akçabağlar yolu, 79000 Merkez/Kilis', 36.70324, 37.10892, 120, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 79
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 79000) + 1, 79, 'Kilis 7 Aralık Üniversitesi Karataş Kampüsü Otoparkı', 'Merkez', 'Necmettin Erbakan Mahallesi, Mehmet Temel Caddesi, 79103 Merkez/Kilis', 36.71794, 37.12378, 450, 'acik', 'universite', 0, 10, 15, 20, 30, 250, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 79
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 79000) + 1, 79, 'Kilis Otogarı Otoparkı', 'Merkez', 'Yavuz Sultan Selim Mahallesi, İlhami Toprak Caddesi, 79103 Merkez/Kilis', 36.71003, 37.11890, 100, 'acik', 'otogar_havalimani', 15, 30, 40, 60, 100, 1000, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 79
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 79000) + 1, 79, 'Kilis Adliyesi Otoparkı', 'Merkez', 'Doğan Güreş Paşa Mahallesi, Mustafa Eren Caddesi, 79103 Merkez/Kilis', 36.71160, 37.13043, 80, 'acik', 'is_merkezi', 30, 25, 35, 50, 75, 750, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 79
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 80000) + 1, 80, 'Bahçe Devlet Hastanesi Otoparkı', 'Bahçe', 'Cumhuriyet Mahallesi, İstiklal, Bahçe/Osmaniye', 37.20025, 36.57012, 220, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 80
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 80000) + 1, 80, 'Osmaniye Korkut Ata Üniversitesi Karacaoğlan Yerleşkesi Otoparkı', 'Merkez', 'Fakıuşağı Mahallesi, Osmaniye Korkut Ata Üniversitesi (OKÜ) İç Yolu, 80000 Merkez/Osmaniye', 37.04106, 36.22103, 520, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 80
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 80000) + 1, 80, 'Osmaniye Otogarı Otoparkı', 'Merkez', 'Dumlupınar Mahallesi, İskender Türkmen Caddesi, 80010 Merkez/Osmaniye', 37.10102, 36.24430, 140, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 80
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 80000) + 1, 80, 'Osmaniye Adliyesi Otoparkı', 'Merkez', 'Adnan Menderes Mahallesi, Şair Abay Kunanbay Caddesi, 80000 Merkez/Osmaniye', 37.06561, 36.23250, 100, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 80
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 80000) + 1, 80, 'Bahçe Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı', 'Bahçe', 'Cumhuriyet Mahallesi, İstiklal, Bahçe/Osmaniye', 37.19734, 36.57269, 200, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 80
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 80000) + 1, 80, 'Osmaniye Devlet Hastanesi Otoparkı', 'Merkez', 'Rızaiye Mahallesi, Musa Şahin Bulvarı, 80020 Merkez/Osmaniye', 37.08331, 36.27421, 230, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 80
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 81000) + 1, 81, 'Düzce Üniversitesi Tıp Fakültesi Hastanesi Otoparkı', 'Merkez', 'Şehit Murat Demir, Kampüs İçi Yollar, 81110 Merkez/Düzce', 40.90400, 31.17538, 620, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 81
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 81000) + 1, 81, 'Hacı Bayramzade Kapalı Otoparkı', 'Merkez', 'Şerefiye Mahallesi, Necatibey Sokak, 81000 Merkez/Düzce', 40.84126, 31.16132, 410, 'kapali', 'carsi', 15, 55, 75, 120, 175, 1750, 'tahmini', '07:00', '23:00', 'acik'
  FROM otoparklar WHERE sehir_id = 81
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 81000) + 1, 81, 'Düzce Üniversitesi Konuralp Yerleşkesi Otoparkı', 'Merkez', 'Orhangazi, Düzce Üniversitesi, 81110 Merkez/Düzce', 40.90477, 31.18029, 530, 'acik', 'universite', 0, 15, 20, 30, 40, 350, 'tahmini', '07:00', '22:00', 'acik'
  FROM otoparklar WHERE sehir_id = 81
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 81000) + 1, 81, 'Düzce Belediyesi Şehirlerarası Otobüs Terminali Otoparkı', 'Merkez', 'Darıcı, Otogar içi yollar, 81000 Merkez/Düzce', 40.82822, 31.16781, 150, 'acik', 'otogar_havalimani', 15, 40, 55, 85, 140, 1400, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 81
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 81000) + 1, 81, 'Düzce Adalet Sarayı Otoparkı', 'Merkez', 'Şıralık, Mimar Sinan Caddesi, 81030 Merkez/Düzce', 40.82614, 31.18898, 120, 'acik', 'is_merkezi', 30, 35, 50, 70, 105, 1050, 'tahmini', '08:00', '18:00', 'kapali'
  FROM otoparklar WHERE sehir_id = 81
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

INSERT INTO otoparklar (id, sehir_id, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika, ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi, acilis_saati, kapanis_saati, hafta_sonu)
SELECT COALESCE(MAX(id), 81000) + 1, 81, 'Düzce Atatürk Devlet Hastanesi Otoparkı', 'Merkez', 'Doğanlı, 9215. Sokak, 81100 Merkez/Düzce', 40.81142, 31.24069, 270, 'acik', 'hastane', 0, 0, 0, 0, 0, 0, 'tahmini', '00:00', '24:00', 'acik'
  FROM otoparklar WHERE sehir_id = 81
ON CONFLICT (sehir_id, ad) DO UPDATE SET ilce = EXCLUDED.ilce, adres = EXCLUDED.adres, enlem = EXCLUDED.enlem, boylam = EXCLUDED.boylam, kapasite = EXCLUDED.kapasite, tur = EXCLUDED.tur, profil = EXCLUDED.profil, ucretsiz_dakika = EXCLUDED.ucretsiz_dakika, ucret_1saat = EXCLUDED.ucret_1saat, ucret_2saat = EXCLUDED.ucret_2saat, ucret_4saat = EXCLUDED.ucret_4saat, ucret_gunluk = EXCLUDED.ucret_gunluk, abonman_aylik = EXCLUDED.abonman_aylik, tarife_kaynagi = EXCLUDED.tarife_kaynagi, acilis_saati = EXCLUDED.acilis_saati, kapanis_saati = EXCLUDED.kapanis_saati, hafta_sonu = EXCLUDED.hafta_sonu;

-- CSV'den çıkarılan simülasyon otoparkları silinir (araç hareketleriyle birlikte).
-- Eklemelerden SONRA yapılır: silinen numara yeni bir otoparka verilmesin.
DELETE FROM otoparklar o
 WHERE o.kaynak = 'simulasyon'
   AND NOT EXISTS (SELECT 1 FROM (VALUES
        (1, 'Adana Alparslan Türkeş Bilim ve Teknoloji Üniversitesi Otoparkı'),
        (1, 'Adana Kadın Doğum ve Çocuk Hastalıkları Hastanesi Otoparkı'),
        (1, 'Adana Karşıyaka Devlet Hastanesi Otoparkı'),
        (1, 'Adana Şehir Hastanesi Otoparkı'),
        (1, 'Ceyhan Adliyesi Otoparkı'),
        (1, 'Ceyhan Otogarı Otoparkı'),
        (1, 'Dr. Ekrem Tok Ruh Sağlığı ve Hastalıkları Hastanesi Otoparkı'),
        (1, 'Yüreğir Otogarı Otoparkı'),
        (1, 'Çukurova Üniversitesi Otoparkı'),
        (1, 'Çukurova Üniversitesi Tıp Fakültesi Balcalı Hastanesi Otoparkı'),
        (2, 'Adıyaman Adliyesi Otoparkı'),
        (2, 'Adıyaman Havalimanı Otoparkı'),
        (2, 'Adıyaman Otogar Otoparkı'),
        (2, 'Adıyaman Üniversitesi Eğitim Araştırma Hastanesi Otoparkı'),
        (2, 'Adıyaman Üniversitesi Otoparkı'),
        (2, 'Nemrut Dağı Milli Parkı Otoparkı'),
        (3, 'Afyon Kocatepe Üniversitesi Ahmet Necdet Sezer Kampüsü Otoparkı'),
        (3, 'Afyonkarahisar Devlet Hastanesi Otoparkı'),
        (3, 'Afyonkarahisar Sağlık Bilimleri Üniversitesi Hastanesi Otoparkı'),
        (3, 'Bolvadin Adliyesi Otoparkı'),
        (3, 'Bolvadin Otogarı Otoparkı'),
        (3, 'Sultandağı Devlet Hastanesi Otoparkı'),
        (4, 'Ağrı Belediyesi Otoparkı'),
        (4, 'Ağrı Havaalanı Otoparkı'),
        (4, 'Ağrı Kadın ve Çocuk Hastanesi Otoparkı'),
        (4, 'Ağrı Otogarı Otoparkı'),
        (4, 'Ağrı İbrahim Çeçen Üniversitesi Otoparkı'),
        (4, 'Diyadin Devlet Hastanesi Otoparkı'),
        (4, 'Doğubayazıt Adliyesi Otoparkı'),
        (4, 'Patnos Devlet Hastanesi Otoparkı'),
        (5, 'Amasya Belediyesi Açık Otoparkı'),
        (5, 'Amasya Belediyesi Otoparkı'),
        (5, 'Amasya Merzifon Havalimanı Otoparkı'),
        (5, 'Amasya Üniversitesi Kirazlıdere Yerleşkesi Otoparkı'),
        (5, 'Amasya Üniversitesi Sabuncuoğlu Şerefeddin Eğitim ve Araştırma Hastanesi Otoparkı'),
        (5, 'Amasya Şehirler Arası Otobüs Terminali Otoparkı'),
        (6, 'Ankara Adalet Sarayı Otoparkı'),
        (6, 'Ankara Bilkent Şehir Hastanesi Otoparkı'),
        (6, 'Ankara Bölge Adliye Mahkemesi Ek Bina Otoparkı'),
        (6, 'Ankara Büyükşehir Belediyesi Otoparkı'),
        (6, 'Ankara Esenboğa Havalimanı Otoparkı'),
        (6, 'Ankara Etlik Şehir Hastanesi Otoparkı'),
        (6, 'Ankara Üniversitesi Tandoğan Yerleşkesi Otoparkı'),
        (6, 'Ankara Şehirlerarası Otobüs Terminali (AŞTİ) Otoparkı'),
        (6, 'Atatürk Eğitim ve Araştırma Hastanesi Semt Polikliniği Otoparkı'),
        (6, 'EGO Park Et Devam Et Otoparkı'),
        (6, 'Gazi Üniversitesi Hastanesi Otoparkı'),
        (6, 'Gazi Üniversitesi Maltepe Yerleşkesi Otoparkı'),
        (6, 'Sıhhiye Çok Katlı Otoparkı'),
        (7, 'Akdeniz Üniversitesi Hastanesi Otoparkı'),
        (7, 'Akdeniz Üniversitesi Otoparkı'),
        (7, 'Alanya Alaaddin Keykubat Üniversitesi Otoparkı'),
        (7, 'Antalya Atatürk Devlet Hastanesi Otoparkı'),
        (7, 'Antalya Eğitim ve Araştırma Hastanesi Otoparkı'),
        (7, 'Antalya Havalimanı (AYT) Otoparkı'),
        (7, 'Antalya Şehir Hastanesi Otoparkı'),
        (7, 'Elmalı Adliyesi Otoparkı'),
        (7, 'Elmalı Otogarı Otoparkı'),
        (7, 'Finike Otogarı Otoparkı'),
        (8, 'Artvin Belediyesi Otoparkı'),
        (8, 'Artvin Devlet Hastanesi Otoparkı'),
        (8, 'Artvin Otogarı Otoparkı'),
        (8, 'Artvin Çoruh Üniversitesi - Şehir Yerleşkesi Otoparkı'),
        (9, 'Adnan Menderes Üniversitesi Güney Yerleşkesi Otoparkı'),
        (9, 'Adnan Menderes Üniversitesi Hastanesi Otoparkı'),
        (9, 'Adnan Menderes Üniversitesi İlhami Ortekin Sağlık Merkezi Otoparkı'),
        (9, 'Aydın Adnan Menderes Üniversitesi Otoparkı'),
        (9, 'Aydın Atatürk Devlet Hastanesi Otoparkı'),
        (9, 'Aydın Şehir Hastanesi Otoparkı'),
        (9, 'Davutlar Otogarı Otoparkı'),
        (9, 'Güzelçamlı Otogarı Otoparkı'),
        (9, 'Nazilli Adliyesi Otoparkı'),
        (10, 'Altıeylül Katlı Otoparkı'),
        (10, 'Ayvalık Otogarı Otoparkı'),
        (10, 'Balıkesir Atatürk Şehir Hastanesi Otoparkı'),
        (10, 'Balıkesir Devlet Hastanesi Otoparkı'),
        (10, 'Balıkesir Garı Otoparkı'),
        (10, 'Balıkesir Üniversitesi Hastanesi Otoparkı'),
        (10, 'Balıkesir Üniversitesi Çağış Yerleşkesi Otoparkı'),
        (10, 'Bandırma Eğitim ve Araştırma Hastanesi Otoparkı'),
        (10, 'Bandırma Onyedi Eylül Üniversitesi Otoparkı'),
        (10, 'Bandırma Otobüs Terminali Otoparkı'),
        (10, 'Edremit Devlet Hastanesi Otoparkı'),
        (10, 'Edremit Otogarı Otoparkı'),
        (10, 'Karesi Belediyesi Otoparkı'),
        (10, 'Karesi Katlı Otoparkı 1'),
        (10, 'Karesi Katlı Otoparkı 2'),
        (11, 'Bilecik Belediyesi Otoparkı'),
        (11, 'Bilecik Eğitim ve Araştırma Hastanesi Otoparkı'),
        (11, 'Bilecik Şeyh Edebali Üniversitesi Otoparkı'),
        (11, 'Bozüyük Otogarı Otoparkı'),
        (12, 'Bingöl Havalimanı Otoparkı'),
        (12, 'Bingöl Otogarı Otoparkı'),
        (12, 'Bingöl Üniversitesi Otoparkı'),
        (12, 'Solhan İlçe Devlet Hastanesi Otoparkı'),
        (13, 'Bitlis Belediyesi Otoparkı'),
        (13, 'Bitlis Eren Üniversitesi Rahva Yerleşkesi Otoparkı'),
        (13, 'Bitlis Tatvan Devlet Hastanesi Otoparkı'),
        (13, 'Tatvan Otogarı Otoparkı'),
        (14, 'Abant İzzet Baysal Üniversitesi Şehir Yerleşkesi Otoparkı'),
        (14, 'AİBÜ İzzet Baysal Eğitim ve Araştırma Hastanesi Otoparkı'),
        (14, 'Bolu Katlı Otoparkı'),
        (14, 'Bolu Şehirlerarası Otobüs Terminali Otoparkı'),
        (14, 'Boluspor Katlı Otoparkı'),
        (14, 'İzzet Baysal Kadın Doğum Hastanesi Otoparkı'),
        (15, 'Burdur Belediyesi Otoparkı'),
        (15, 'Burdur Devlet Hastanesi Otoparkı'),
        (15, 'Burdur Otogarı Otoparkı'),
        (15, 'Mehmet Akif Ersoy Üniversitesi İstiklal Yerleşkesi Otoparkı'),
        (16, 'Bursa Adliyesi Otoparkı'),
        (16, 'Bursa Devlet Hastanesi Otoparkı'),
        (16, 'Bursa Uludağ Üniversitesi Otoparkı'),
        (16, 'Bursa Yenişehir Havalimanı (YEI) Otoparkı'),
        (16, 'Bursa Şehir Hastanesi Otoparkı'),
        (16, 'Bursa Şehirlerarası Otobüs Terminali Otoparkı'),
        (16, 'Gürsu Cüneyt Yıldız Devlet Hastanesi Otoparkı'),
        (16, 'Karacabey Belediyesi Katlı Otoparkı'),
        (16, 'Karacabey Otogarı Otoparkı'),
        (16, 'Mustafakemalpaşa Otogarı Otoparkı'),
        (16, 'Yüksek İhtisas Eğitim ve Araştırma Hastanesi Otoparkı'),
        (16, 'Çekirge Devlet Hastanesi Otoparkı'),
        (16, 'İlker Çelikcan Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı'),
        (17, 'Çanakkale 15 Temmuz Demokrasi Otogarı Otoparkı'),
        (17, 'Çanakkale 18 Mart Üniversitesi Araştırma ve Uygulama Hastanesi Otoparkı'),
        (17, 'Çanakkale Adliyesi Otoparkı'),
        (17, 'Çanakkale Havalimanı Otoparkı'),
        (17, 'Çanakkale Onsekiz Mart Üniversitesi Otoparkı'),
        (18, 'Çankırı Belediyesi Otoparkı'),
        (18, 'Çankırı Devlet Hastanesi Otoparkı'),
        (18, 'Çankırı Karatekin Üniversitesi Otoparkı'),
        (18, 'Çankırı Otobüs Terminali Otoparkı'),
        (19, 'Hitit Üniversitesi Erol Olçok Eğitim ve Araştırma Hastanesi Otoparkı'),
        (19, 'Hitit Üniversitesi Çorum Eğitim ve Araştırma Hastanesi Otoparkı'),
        (19, 'Çorum Adliyesi Otoparkı'),
        (19, 'Çorum Belediyesi Otoparkı'),
        (19, 'Çorum Hitit Üniversitesi Otoparkı'),
        (19, 'Çorum Şehirler Arası Otobüs Terminali Otoparkı'),
        (20, 'Acıpayam Otogarı Otoparkı'),
        (20, 'Denizli Büyükşehir Belediyesi Otoparkı'),
        (20, 'Denizli Devlet Hastanesi Otoparkı'),
        (20, 'Denizli Çardak Havaalanı Otoparkı'),
        (20, 'Pamukkale Üniversitesi Kınıklı Yerleşkesi Otoparkı'),
        (20, 'Pamukkale Üniversitesi Tıp Fakültesi Hastanesi Otoparkı'),
        (20, 'Sarayköy Otogarı Otoparkı'),
        (20, 'Servergazi Devlet Hastanesi Otoparkı'),
        (20, 'Tavas Devlet Hastanesi Otoparkı'),
        (21, 'Bismil Devlet Hastanesi Otoparkı'),
        (21, 'Dicle Üniversitesi Otoparkı'),
        (21, 'Diyarbakır Adliyesi Otoparkı'),
        (21, 'Diyarbakır Bölge Adliye Mahkemesi Otoparkı'),
        (21, 'Diyarbakır Havalimanı Otoparkı'),
        (21, 'Diyarbakır Otogarı Otoparkı'),
        (21, 'Diyarbakır SBÜ Gazi Yaşargil Eğitim ve Araştırma Hastanesi Otoparkı'),
        (21, 'Diyarbakır Selahaddin Eyyubi Devlet Hastanesi Otoparkı'),
        (21, 'Eğil İlçe Devlet Hastanesi Otoparkı'),
        (21, 'Kocaköy Devlet Hastanesi Otoparkı'),
        (21, 'Çınar Devlet Hastanesi Otoparkı'),
        (22, 'Edirne Devlet Hastanesi Merkez Ünitesi Otoparkı'),
        (22, 'Edirne Sultan 1. Murat Devlet Hastanesi Otoparkı'),
        (22, 'Trakya Üniversitesi Balkan Yerleşkesi Otoparkı'),
        (22, 'Trakya Üniversitesi Hastanesi Otoparkı'),
        (22, 'Uzunköprü Adliyesi Otoparkı'),
        (22, 'Uzunköprü Otogarı Otoparkı'),
        (23, 'Elazığ Fethi Sekin Şehir Hastanesi Otoparkı'),
        (23, 'Elazığ Şehirlerarası Otobüs Terminali Otoparkı'),
        (23, 'Fırat Üniversitesi Hastanesi Otoparkı'),
        (23, 'Fırat Üniversitesi Otoparkı'),
        (23, 'Palu Devlet Hastanesi Otoparkı'),
        (24, 'Erzincan Binali Yıldırım Otobüs Terminali Otoparkı'),
        (24, 'Erzincan Binali Yıldırım Üniversitesi Yalnızbağ Yerleşkesi Otoparkı'),
        (24, 'Erzincan Yıldırım Akbulut Havalimanı Otoparkı'),
        (24, 'Mengücek Gazi Eğitim ve Araştırma Hastanesi Işıkpınar Yerleşkesi Otoparkı'),
        (24, 'Mengücek Gazi Eğitim ve Araştırma Hastanesi Karaağaç Yerleşkesi Otoparkı'),
        (25, 'Atatürk Üniversitesi Araştırma Hastanesi Otoparkı'),
        (25, 'Atatürk Üniversitesi Otoparkı'),
        (25, 'Aşkale Devlet Hastanesi Otoparkı'),
        (25, 'Erzurum Bölge Eğitim ve Araştırma Hastanesi Otoparkı'),
        (25, 'Erzurum Büyükşehir Belediyesi Otoparkı'),
        (25, 'Erzurum Havalimanı Otoparkı'),
        (25, 'Erzurum Şehirlerarası Otobüs Terminali Otoparkı'),
        (25, 'Oltu İlçe Devlet Hastanesi Otoparkı'),
        (25, 'Palandöken Devlet Hastanesi Otoparkı'),
        (26, 'Anadolu Üniversitesi Otoparkı'),
        (26, 'Eskişehir Adliye Sarayı Otoparkı'),
        (26, 'Eskişehir Hasan Polatkan Havalimanı Otoparkı'),
        (26, 'Eskişehir Teknik Üniversitesi 2 Eylül Kampüsü Otoparkı'),
        (26, 'Eskişehir Şehirlerarası Otobüs Terminali Otoparkı'),
        (26, 'Mihalıççık Gün Sazak Devlet Hastanesi Otoparkı'),
        (26, 'Sivrihisar İlçe Devlet Hastanesi Otoparkı'),
        (26, 'Yunus Emre Devlet Hastanesi Otoparkı'),
        (26, 'Yunus Emre Devlet Hastanesi İki Eylül Hizmet Binası Otoparkı'),
        (27, '25 Aralık Devlet Hastanesi Otoparkı'),
        (27, 'Dr. Ersin Arslan Eğitim ve Araştırma Hastanesi Mücahitler Ek Binası Otoparkı'),
        (27, 'Gaziantep Büyükşehir Belediyesi Otoparkı'),
        (27, 'Gaziantep Katlı Otoparkı'),
        (27, 'Gaziantep Otogar Otoparkı'),
        (27, 'Gaziantep Oğuzeli Uluslararası Havalimanı Otoparkı'),
        (27, 'Gaziantep Üniversitesi Merkez Yerleşkesi Otoparkı'),
        (27, 'Gaziantep Üniversitesi Tıp Fakültesi Hastanesi Otoparkı'),
        (27, 'Gaziantep İslam Bilim ve Teknoloji Üniversitesi Otoparkı'),
        (27, 'Gaziantep Şehir Hastanesi Otoparkı'),
        (27, 'Şehitkamil Belediyesi Otoparkı'),
        (28, 'Bulancak Belediyesi Otoparkı'),
        (28, 'Bulancak Otogarı Otoparkı'),
        (28, 'Espiye Adliyesi Otoparkı'),
        (28, 'Giresun Kadın Doğum ve Çocuk Hastalıkları Eğitim ve Araştırma Hastanesi Otoparkı'),
        (28, 'Giresun Üniversitesi Eğitim ve Araştırma Hastanesi Otoparkı'),
        (28, 'Giresun Üniversitesi Nizamiye Yerleşkesi Otoparkı'),
        (29, 'Gümüşhane Belediyesi Otoparkı'),
        (29, 'Gümüşhane Devlet Hastanesi Otoparkı'),
        (29, 'Gümüşhane Geçici Otobüs Terminali Otoparkı'),
        (29, 'Gümüşhane Üniversitesi Otoparkı'),
        (30, 'Hakkari Devlet Hastanesi Otoparkı'),
        (30, 'Hakkari Yüksekova Selahaddin Eyyubi Havalimanı Otoparkı'),
        (30, 'Hakkari Üniversitesi Zeynel Bey Yerleşkesi Otoparkı'),
        (30, 'Yüksekova Otogarı Otoparkı'),
        (31, 'Antakya Otogarı Otoparkı'),
        (31, 'Defne Devlet Hastanesi Otoparkı'),
        (31, 'Erzin Devlet Hastanesi Otoparkı'),
        (31, 'Erzin Şehirlerarası Otobüs Terminali Otoparkı'),
        (31, 'Hatay Devlet Hastanesi Otoparkı'),
        (31, 'Kırıkhan Adliyesi Otoparkı'),
        (31, 'Kırıkhan Devlet Hastanesi Otoparkı'),
        (31, 'Mustafa Kemal Üniversitesi Tayfun Sökmen Kampüsü Otoparkı'),
        (31, 'İskenderun Devlet Hastanesi Otoparkı'),
        (31, 'İskenderun Teknik Üniversitesi Otoparkı'),
        (32, 'Isparta Otogarı Otoparkı'),
        (32, 'Isparta Süleyman Demirel Havalimanı Otoparkı'),
        (32, 'Isparta Şehir Hastanesi Otoparkı'),
        (32, 'Isparta Şehit Yunus Emre Devlet Hastanesi Otoparkı'),
        (32, 'Prof. Dr. Timuçin Baykul Engelsiz Ağız ve Diş Sağlığı Hastanesi Otoparkı'),
        (32, 'Süleyman Demirel Üniversitesi Doğu Yerleşkesi Otoparkı'),
        (32, 'Yalvaç Adliyesi Otoparkı'),
        (33, 'Anamur Otogarı Otoparkı'),
        (33, 'Mersin Toros Devlet Hastanesi Otoparkı'),
        (33, 'Mersin Üniversitesi Çiftlikköy Merkez Kampüsü Otoparkı'),
        (33, 'Mersin Şehir Hastanesi Otoparkı'),
        (33, 'Mezitli Belediyesi Otoparkı'),
        (33, 'Silifke Otogarı Otoparkı'),
        (33, 'Tarsus Adliyesi Otoparkı'),
        (33, 'Tarsus Devlet Hastanesi Otoparkı'),
        (33, 'Tarsus Üniversitesi Otoparkı'),
        (33, 'Yenişehir Belediyesi Ek Hizmet Birimi Otoparkı'),
        (33, 'Çukurova Uluslararası Havalimanı Otoparkı'),
        (35, '1359 Sokak Yol Kenarı Otoparkı'),
        (35, '1362 Sokak Yol Kenarı Otoparkı'),
        (35, '1380 Sokak Yol Kenarı Otoparkı'),
        (35, '1393 Sokak Yol Kenarı Otoparkı'),
        (35, '1420 Sokak Yol Kenarı Otoparkı'),
        (35, '1421 Sokak Yol Kenarı Otoparkı'),
        (35, '1434 Sokak Yol Kenarı Otoparkı'),
        (35, '1486 Sokak Yol Kenarı Otoparkı'),
        (35, 'Ahmed Adnan Saygun Sanat Merkezi Otoparkı'),
        (35, 'Akdeniz Caddesi Yol Kenarı Otoparkı'),
        (35, 'Alaybey Katlı Otoparkı'),
        (35, 'Ali Çetinkaya Bulvarı Yol Kenarı Otoparkı'),
        (35, 'Alman Konsolosluğu Yol Kenarı Otoparkı'),
        (35, 'Alsancak Devlet Hastanesi Yol Kenarı Otoparkı'),
        (35, 'Alsancak Punta Otoparkı'),
        (35, 'Alsancak Tam Otomatik Otoparkı'),
        (35, 'Alsancak Yer Altı Otoparkı'),
        (35, 'Bahriye Üçok Yol Altı Otoparkı'),
        (35, 'Behçet Uz Çocuk Hastanesi Yol Kenarı Otoparkı'),
        (35, 'Bornova Katlı Otoparkı'),
        (35, 'Bostanlı Vapur İskelesi Otoparkı'),
        (35, 'Buca Kasaplar Meydanı Yeraltı Otoparkı'),
        (35, 'Efes -1 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı'),
        (35, 'Efes -2 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı'),
        (35, 'Eşrefpaşa Hastanesi Yol Kenarı Otoparkı'),
        (35, 'Eşrefpaşa Katlı Otoparkı'),
        (35, 'Fuar 26 Ağustos Yol Kenarı Otoparkı'),
        (35, 'Gaziemir Katlı Otoparkı'),
        (35, 'Gaziemir Sakarya Otoparkı'),
        (35, 'Göztepe Katlı Otoparkı'),
        (35, 'Gündoğdu -1 Yol Kenarı Otoparkı'),
        (35, 'Gündoğdu -2 Yol Kenarı Otoparkı'),
        (35, 'Güneşli Otoparkı'),
        (35, 'Hakimevleri Katlı Otoparkı'),
        (35, 'Hatay Pazar Yeri Katlı Otoparkı'),
        (35, 'Hilton -1 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı'),
        (35, 'Hilton -2 (gaziosman Paşa Bulvarı) Yol Kenarı Otoparkı'),
        (35, 'Hürriyet Bulvarı Yol Kenarı Otoparkı'),
        (35, 'Kahramanlar Katlı Otoparkı'),
        (35, 'Karabağlar Selvili Otoparkı'),
        (35, 'Karşıyaka Anayasa Otoparkı'),
        (35, 'Karşıyaka İskele Otoparkı'),
        (35, 'Kazım Dirik Yol Kenarı Otoparkı'),
        (35, 'Kocakapı Otoparkı'),
        (35, 'Konak Doğum Hastanesi (karşısı) Yol Kenarı Otoparkı'),
        (35, 'Kültürpark Yer Altı Otoparkı'),
        (35, 'Kız Meslek Lisesi Yol Kenarı Otoparkı'),
        (35, 'Liman -1 Yol Kenarı Otoparkı'),
        (35, 'Liman -2 Yol Kenarı Otoparkı'),
        (35, 'Liman -3 Yol Kenarı Otoparkı'),
        (35, 'Mimar Kemalettin Katlı Otoparkı'),
        (35, 'Mustafa Bey Caddesi -1 Yol Kenarı Otoparkı'),
        (35, 'Mustafa Bey Caddesi -2 Yol Kenarı Otoparkı'),
        (35, 'Nato Yol Kenarı Otoparkı'),
        (35, 'Necatibey Caddesi Yol Kenarı Otoparkı'),
        (35, 'Pelikan Otoparkı'),
        (35, 'Plevne Bulvarı - 2 Yol Kenarı Otoparkı'),
        (35, 'Rektörlük - 1 (cumhuriyet Bulv. Üzerinde) Yol Kenarı Otoparkı'),
        (35, 'Rektörlük - 2 (cumhuriyet Bulv. Üzerinde) Yol Kenarı Otoparkı'),
        (35, 'Smyrna Açık Alan Otoparkı'),
        (35, 'Smyrna Tam Otomatik Otoparkı'),
        (35, 'Tekel - 1 Yol Kenarı Otoparkı'),
        (35, 'Tekel - 2 Yol Kenarı Otoparkı'),
        (35, 'Trt (1394 Sokak) Yol Kenarı Otoparkı'),
        (35, 'Vasıfçınar Bulvarı - 1 Yol Kenarı Otoparkı'),
        (35, 'Yenişehir Gıda Çarşısı Otoparkı'),
        (35, 'Yeşilyurt Kültür Merkezi Yeraltı Otoparkı'),
        (35, 'Ziya Gökalp Bulvarı - 1 Yol Kenarı Otoparkı'),
        (35, 'Çankaya Katlı Otoparkı'),
        (35, 'İnciraltı Tiyatro Otoparkı'),
        (35, 'İnciraltı Çınar Otoparkı'),
        (35, 'İzmir Sineması Yol Kenarı Otoparkı'),
        (35, 'İzmir Ticaret Odası Yol Kenarı Otoparkı'),
        (35, 'İzulaş Yol Kenarı Otoparkı'),
        (35, 'Şair Eşref Bulvarı - 1 Yol Kenarı Otoparkı'),
        (35, 'Şair Eşref Bulvarı - 2 Yol Kenarı Otoparkı'),
        (36, 'Kafkas Üniversitesi Otoparkı'),
        (36, 'Kafkas Üniversitesi Sağlık Araştırma ve Uygulama Hastanesi Otoparkı'),
        (36, 'Kars Harakani Devlet Hastanesi Otoparkı'),
        (36, 'Kars Harakani Havalimanı Otoparkı'),
        (36, 'Kars Kadın Doğum ve Çocuk Hastalıkları Hastanesi Otoparkı'),
        (36, 'Kars Otogarı Otoparkı'),
        (37, 'Kastamonu Belediyesi Otoparkı'),
        (37, 'Kastamonu Devlet Hastanesi Otoparkı'),
        (37, 'Kastamonu Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı'),
        (37, 'Kastamonu Havalimanı Otoparkı'),
        (37, 'Kastamonu Otobüs Terminali Otoparkı'),
        (37, 'Kastamonu Üniversitesi Otoparkı'),
        (38, 'Abdullah Gül Üniversitesi Sümer Kampüsü Otoparkı'),
        (38, 'Erciyes Üniversitesi Otoparkı'),
        (38, 'Erciyes Üniversitesi Tıp Fakültesi Gevher Nesibe Hastanesi Otoparkı'),
        (38, 'Kayseri Atatürk Otoparkı'),
        (38, 'Kayseri Büyükşehir Belediyesi Otoparkı'),
        (38, 'Kayseri Erkilet Havalimanı Otoparkı'),
        (38, 'Kayseri Eğitim ve Araştırma Hastanesi Otoparkı'),
        (38, 'Kayseri Hunat Otoparkı'),
        (38, 'Kayseri Yeşil Mahalle Mini Terminali Otoparkı'),
        (38, 'Kayseri Şehir Hastanesi Otoparkı'),
        (38, 'Kocasinan Belediyesi Otoparkı'),
        (38, 'Seyyid Burhanettin Devlet Hastanesi Otoparkı'),
        (39, 'Kırklareli Adliyesi Otoparkı'),
        (39, 'Kırklareli Eğitim ve Araştırma Hastanesi Otoparkı'),
        (39, 'Kırklareli Üniversitesi MYO Otoparkı'),
        (39, 'Lüleburgaz Devlet Hastanesi Otoparkı'),
        (39, 'Lüleburgaz Otogarı Otoparkı'),
        (39, 'Vize Devlet Hastanesi Otoparkı'),
        (40, 'Ahi Evran Üniversitesi Eğitim ve Araştırma Hastanesi Mucur Ek Hizmet Birimi Otoparkı'),
        (40, 'Kırşehir Ahi Evran Üniversitesi Merkez Yerleşkesi Otoparkı'),
        (40, 'Kırşehir Belediyesi Otoparkı'),
        (40, 'Kırşehir Otogarı Otoparkı'),
        (41, 'Cengiz Topel Havalimanı Otoparkı'),
        (41, 'Derince Belediyesi Otoparkı'),
        (41, 'Gölcük Otobüs Terminali Otoparkı'),
        (41, 'Kartepe Belediyesi Otoparkı'),
        (41, 'Kocaeli Adliyesi Otoparkı'),
        (41, 'Kocaeli Derince Eğitim ve Araştırma Hastanesi Otoparkı'),
        (41, 'Kocaeli Üniversitesi Arslanbey Yerleşkesi Otoparkı'),
        (41, 'Kocaeli Üniversitesi Tıp Fakültesi Hastanesi Otoparkı'),
        (41, 'Kocaeli Üniversitesi Umuttepe Yerleşkesi Otoparkı'),
        (41, 'Kocaeli Şehir Hastanesi Fiziksel Tıp ve Rehabilitasyon (FTR) Otoparkı'),
        (41, 'Kocaeli Şehir Hastanesi Otoparkı'),
        (41, 'Kocaeli Şehirlerarası Otobüs Terminali Otoparkı'),
        (41, 'SEKA Devlet Hastanesi Otoparkı'),
        (42, 'Beyhekim Devlet Hastanesi Otoparkı'),
        (42, 'Konya Adalet Sarayı Otoparkı'),
        (42, 'Konya Havalimanı Otoparkı'),
        (42, 'Konya Karatay Otobüs Terminali Otoparkı'),
        (42, 'Konya Teknik Üniversitesi Sürekli Eğitim Uygulama ve Araştırma Merkezi Otoparkı'),
        (42, 'Meram Devlet Hastanesi Otoparkı'),
        (42, 'Necmettin Erbakan Üniversitesi Meram Sağlık Yerleşkesi Otoparkı'),
        (42, 'Sarayönü Devlet Hastanesi Otoparkı'),
        (42, 'Zindankale Katlı Otoparkı'),
        (42, 'Çumra Adliye Otoparkı'),
        (42, 'Çumra Devlet Hastanesi Otoparkı'),
        (42, 'Şems Katlı Otoparkı'),
        (43, 'DPÜ Kütahya Evliya Çelebi Eğitim ve Araştırma Hastanesi Ek Bina Otoparkı'),
        (43, 'Dumlupınar Üniversitesi Germiyan Yerleşkesi Otoparkı'),
        (43, 'Kütahya Şehir Hastanesi Otoparkı'),
        (43, 'Kütahya Şehir Hastanesi Yoncalı Yerleşkesi Otoparkı'),
        (43, 'Tavşanlı Otogarı Otoparkı'),
        (43, 'Zafer Havalimanı Otoparkı'),
        (44, 'Battalgazi Devlet Hastanesi Otoparkı'),
        (44, 'Darende Hulusi Efendi Devlet Hastanesi Otoparkı'),
        (44, 'Malatya Eğitim ve Araştırma Hastanesi Otoparkı'),
        (44, 'Malatya Havalimanı Otoparkı'),
        (44, 'Malatya Onkoloji Hastanesi Otoparkı'),
        (44, 'Malatya Otogarı (MAŞTİ) Otoparkı'),
        (44, 'Malatya Turgut Özal Üniversitesi Otoparkı'),
        (44, 'Yeşilyurt Hasan Çalık Devlet Hastanesi Otoparkı'),
        (44, 'İnönü Üniversitesi Otoparkı'),
        (45, 'Akhisar Belediye Katlı Otoparkı'),
        (45, 'Alaşehir Otogarı Otoparkı'),
        (45, 'Demirci Devlet Hastanesi Otoparkı'),
        (45, 'Manisa Adliyesi Otoparkı'),
        (45, 'Manisa Celal Bayar Üniversitesi Hafsa Sultan Eğitim ve Araştırma Hastanesi Servisleri Otoparkı'),
        (45, 'Manisa Celal Bayar Üniversitesi Muradiye Kampüsü Otoparkı'),
        (45, 'Manisa Ruh Sağlığı ve Hastalıkları Hastanesi Otoparkı'),
        (45, 'Manisa Tam Otomasyonlu Otoparkı'),
        (45, 'Manisa Şehir Hastanesi Otoparkı'),
        (45, 'Merkezefendi Devlet Hastanesi Otoparkı'),
        (45, 'Salihli Otogarı Otoparkı'),
        (46, 'Elbistan Otogarı Otoparkı'),
        (46, 'Kahramanmaraş Adliyesi Otoparkı'),
        (46, 'Kahramanmaraş Ağız ve Diş Sağlığı Hastanesi Otoparkı'),
        (46, 'Kahramanmaraş Büyükşehir Belediyesi Otoparkı'),
        (46, 'Kahramanmaraş Devlet Hastanesi Otoparkı'),
        (46, 'Kahramanmaraş Necip Fazıl Şehir Hastanesi Otoparkı'),
        (46, 'Kahramanmaraş Otogarı Otoparkı'),
        (46, 'Kahramanmaraş Sütçü İmam Üniversitesi Avşar Kampüsü Otoparkı'),
        (46, 'Kahramanmaraş İstiklal Üniversitesi Karacasu Kampüsü Otoparkı'),
        (46, 'Necip Fazıl Kısakürek Kadın Doğum ve Çocuk Hastanesi Otoparkı'),
        (46, 'Onikişubat Belediyesi Otoparkı'),
        (46, 'Sütçü İmam Üniversitesi Tıp Fakültesi Otoparkı'),
        (47, 'Artuklu Belediyesi Otoparkı'),
        (47, 'Kızıltepe Devlet Hastanesi Otoparkı'),
        (47, 'Kızıltepe Otogar Otoparkı'),
        (47, 'Mardin Artuklu Üniversitesi Yeni Kampüsü Otoparkı'),
        (47, 'Mardin Büyükşehir Belediyesi Otoparkı'),
        (47, 'Mardin Eğitim ve Araştırma Hastanesi Otoparkı'),
        (47, 'Mardin Prof. Dr. Aziz Sancar Havalimanı Otoparkı'),
        (47, 'Mardin Yeni Adalet Sarayı Otoparkı'),
        (47, 'Mardin Şehirler Arası Otogarı Otoparkı'),
        (47, 'Mazıdağı İlçe Devlet Hastanesi Otoparkı'),
        (47, 'Ömerli Devlet Hastanesi Otoparkı'),
        (48, 'Dalaman Havalimanı Otoparkı'),
        (48, 'Marmaris Devlet Hastanesi Otoparkı'),
        (48, 'Marmaris Otogarı Otoparkı'),
        (48, 'Muğla Devlet Hastanesi Otoparkı'),
        (48, 'Muğla Eğitim ve Araştırma Hastanesi Otoparkı'),
        (48, 'Muğla Sıtkı Koçman Üniversitesi Otoparkı'),
        (48, 'Muğla Üniversitesi Sağlık Hizmetleri MYO Otoparkı'),
        (48, 'Ortaca Adliyesi Otoparkı'),
        (48, 'Ortaca Belediyesi Otoparkı'),
        (48, 'Ortaca Devlet Hastanesi Otoparkı'),
        (48, 'İçmeler Otogarı Otoparkı'),
        (49, 'Muş Alparslan Üniversitesi Otoparkı'),
        (49, 'Muş Belediyesi Otoparkı'),
        (49, 'Muş Devlet Hastanesi Otoparkı'),
        (49, 'Muş Otogarı Otoparkı'),
        (50, 'Gülşehir İlçe Devlet Hastanesi Otoparkı'),
        (50, 'Nevşehir Devlet Hastanesi Otoparkı'),
        (50, 'Nevşehir Hacı Bektaş Veli Üniversitesi Otoparkı'),
        (50, 'Nevşehir Kapadokya Havalimanı Otoparkı'),
        (50, 'Nevşehir Otogarı Otoparkı'),
        (50, 'Ürgüp Devlet Hastanesi Otoparkı'),
        (51, 'Niğde Belediyesi Otoparkı'),
        (51, 'Niğde Devlet Hastanesi Ek Hizmet Binası Otoparkı'),
        (51, 'Niğde Otogarı Otoparkı'),
        (51, 'Niğde Ömer Halisdemir Üniversitesi Eğitim ve Araştırma Hastanesi Otoparkı'),
        (51, 'Niğde Ömer Halisdemir Üniversitesi Otoparkı'),
        (51, 'Yeni Çarşı Kent Meydanı Otoparkı'),
        (52, 'Fatsa Devlet Hastanesi Otoparkı'),
        (52, 'Gürgentepe Devlet Hastanesi Otoparkı'),
        (52, 'Ordu Adalet Sarayı Otoparkı'),
        (52, 'Ordu Büyükşehir Belediyesi Durugöl Yerleşkesi Otoparkı'),
        (52, 'Ordu Büyükşehir Belediyesi Otoparkı'),
        (52, 'Ordu Devlet Hastanesi Otoparkı'),
        (52, 'Ordu Giresun Havalimanı Otoparkı'),
        (52, 'Ordu Kadın Doğum ve Çocuk Hastalıkları Hastanesi Otoparkı'),
        (52, 'Ordu Üniversitesi Cumhuriyet Yerleşkesi Otoparkı'),
        (52, 'Ordu Üniversitesi Eğitim Araştırma Hastanesi Otoparkı'),
        (52, 'Ordu Şehir Hastanesi Otoparkı'),
        (52, 'Ordu Şehirlerarası Otobüs Terminali Otoparkı'),
        (53, 'Recep Tayyip Erdoğan Eğitim ve Araştırma Hastanesi Otoparkı'),
        (53, 'Recep Tayyip Erdoğan Üniversitesi Zihni Derin Yerleşkesi Otoparkı'),
        (53, 'Rize Belediyesi Otoparkı'),
        (53, 'Rize Devlet Hastanesi Otoparkı'),
        (53, 'Rize Otogar Otoparkı'),
        (53, 'Rize-Artvin Havalimanı Otoparkı'),
        (54, 'Hendek Adliyesi Otoparkı'),
        (54, 'Kocaali Otobüs Terminali Otoparkı'),
        (54, 'Sakarya Ağız ve Diş Sağlığı Hastanesi Otoparkı'),
        (54, 'Sakarya Eğitim ve Araştırma Hastanesi Otoparkı'),
        (54, 'Sakarya Korucuk Eğitim ve Araştırma Hastanesi Otoparkı'),
        (54, 'Sakarya Uygulamalı Bilimler Üniversitesi Rektörlüğü Otoparkı'),
        (54, 'Sakarya Yenikent Devlet Hastanesi Otoparkı'),
        (54, 'Sakarya Üniversitesi Otoparkı'),
        (54, 'Sakarya Şehir Hastanesi Otoparkı'),
        (54, 'Sapanca Otobüs Terminali Otoparkı'),
        (55, 'Abdullahpaşa Meydanı Otoparkı'),
        (55, 'OMÜ Tıp Fakültesi Sağlık Merkezi Otoparkı'),
        (55, 'Ondokuz Mayıs Üniversitesi Otoparkı'),
        (55, 'Samsun Adliye Sarayı Otoparkı'),
        (55, 'Samsun Büyükşehir Belediyesi Mekanik Otoparkı'),
        (55, 'Samsun Büyükşehir Belediyesi Otoparkı'),
        (55, 'Samsun Eğitim ve Araştırma Hastanesi Atakum Polikliniği Otoparkı'),
        (55, 'Samsun Eğitim ve Araştırma Hastanesi Kadın Doğum ve Çocuk Hastalıkları Ek Hizmet Binası Otoparkı'),
        (55, 'Samsun Otogar Otoparkı'),
        (55, 'Samsun Çarşamba Havalimanı Otoparkı'),
        (55, 'Samsun Üniversitesi Otoparkı'),
        (55, 'Samsun Şehir Hastanesi Otoparkı'),
        (56, 'Siirt Eğitim ve Araştırma Hastanesi Otoparkı'),
        (56, 'Siirt Havaalanı Otoparkı'),
        (56, 'Siirt Otogarı Otoparkı'),
        (56, 'Siirt Üniversitesi Otoparkı'),
        (57, 'Gerze Liman Otoparkı'),
        (57, 'Sinop Atatürk Devlet Hastanesi Ek Hizmet Binası Otoparkı'),
        (57, 'Sinop Havaalanı Otoparkı'),
        (57, 'Sinop Üniversitesi Otoparkı'),
        (58, 'Sivas Bilim ve Teknoloji Üniversitesi Otoparkı'),
        (58, 'Sivas Cumhuriyet Üniversitesi Hastanesi Otoparkı'),
        (58, 'Sivas Devlet Hastanesi Otoparkı'),
        (58, 'Sivas Namoğlu Otoparkı'),
        (58, 'Sivas Nuri Demirağ Havalimanı Otoparkı'),
        (58, 'Sivas Otogarı Otoparkı'),
        (59, 'Saray Adliyesi Otoparkı'),
        (59, 'Saray Belediyesi Otogarı Otoparkı'),
        (59, 'Tekirdağ Devlet Hastanesi Otoparkı'),
        (59, 'Tekirdağ Doktor İsmail Fehmi Cumalıoğlu Şehir Hastanesi Otoparkı'),
        (59, 'Tekirdağ Namık Kemal Üniversitesi Hastanesi Otoparkı'),
        (59, 'Tekirdağ Namık Kemal Üniversitesi Otoparkı'),
        (59, 'Tekirdağ Çorlu Atatürk Havalimanı Otoparkı'),
        (59, 'Çorlu Devlet Hastanesi Otoparkı'),
        (59, 'Çorlu Otogarı Otoparkı'),
        (60, 'Dr. Cevder Aykan Ruh Sağlığı ve Hastalıkları Hastanesi Otoparkı'),
        (60, 'Eski Tokat Belediyesi Otoparkı'),
        (60, 'Tokat Devlet Hastanesi Otoparkı'),
        (60, 'Tokat Gaziosmanpaşa Üniversitesi Otoparkı'),
        (60, 'Tokat Havalimanı Otoparkı'),
        (60, 'Tokat Otogarı Otoparkı'),
        (61, 'Ahi Evren Göğüs Kalp Damar Cerrahisi Eğitim ve Araştırma Hastanesi Otoparkı'),
        (61, 'Akçaabat Otobüs Terminali Otoparkı'),
        (61, 'Karadeniz Teknik Üniversitesi Otoparkı'),
        (61, 'Ortahisar Belediyesi Otoparkı'),
        (61, 'Trabzon Büyükşehir Belediyesi Otoparkı'),
        (61, 'Trabzon Fatih Devlet Hastanesi Otoparkı'),
        (61, 'Trabzon Kanuni Eğitim ve Araştırma Hastanesi - Kaşüstü Kampüsü Otoparkı'),
        (61, 'Trabzon Kanuni Eğitim ve Araştırma Hastanesi - Numune Kampüsü Otoparkı'),
        (61, 'Trabzon Köşk Otoparkı'),
        (61, 'Trabzon Uluslararası Havalimanı Otoparkı'),
        (61, 'Trabzon Üniversitesi Fatih Eğitim Kampüsü Otoparkı'),
        (61, 'Trabzon Şehirler Arası Otobüs Terminali Otoparkı'),
        (62, 'Munzur Üniversitesi Otoparkı'),
        (62, 'Pertek İlçe Devlet Hastanesi Otoparkı'),
        (62, 'Tunceli Devlet Hastanesi Otoparkı'),
        (62, 'Tunceli Otogarı Otoparkı'),
        (63, 'Balıklıgöl Devlet Hastanesi Otoparkı'),
        (63, 'Bozova Devlet Hastanesi Otoparkı'),
        (63, 'Harran Üniversitesi Eyyübiye Kampüsü Otoparkı'),
        (63, 'Harran Üniversitesi Hastanesi Otoparkı'),
        (63, 'Mehmet Akif İnan Eğitim ve Araştırma Hastanesi Haliliye Ek Binası Otoparkı'),
        (63, 'Mehmet Akif İnan Eğitim ve Araştırma Hastanesi Otoparkı'),
        (63, 'Viranşehir Şehirlerarası Otobüs Terminali Otoparkı'),
        (63, 'Şanlıurfa Adliye Otoparkı'),
        (63, 'Şanlıurfa GAP Havalimanı Otoparkı'),
        (63, 'Şanlıurfa Otogarı Otoparkı'),
        (63, 'Şanlıurfa Şehir Hastanesi Otoparkı'),
        (64, 'Banaz Devlet Hastanesi Otoparkı'),
        (64, 'Uşak Adliyesi Otoparkı'),
        (64, 'Uşak Belediyesi Otoparkı'),
        (64, 'Uşak Belediyesi Sağlıklı Yaşam ve Eğitim Merkezi Otoparkı'),
        (64, 'Uşak Eğitim ve Araştırma Hastanesi Otoparkı'),
        (64, 'Uşak Havalimanı Otoparkı'),
        (64, 'Uşak Otogarı Otoparkı'),
        (64, 'Uşak Üniversitesi 1 Eylül Yerleşkesi Otoparkı'),
        (65, 'Erciş Devlet Hastanesi Otoparkı'),
        (65, 'Gevaş İlçe Devlet Hastanesi Otoparkı'),
        (65, 'Muradiye Devlet Hastanesi Otoparkı'),
        (65, 'Tuşba Belediyesi Otoparkı'),
        (65, 'Van Bölge Eğitim ve Araştırma Hastanesi Otoparkı'),
        (65, 'Van Büyükşehir Belediyesi Otoparkı'),
        (65, 'Van Ferit Melen Havalimanı Otoparkı'),
        (65, 'Van Şehirlerarası Otobüs Terminali Otoparkı'),
        (65, 'Yüzüncü Yıl Üniversitesi Zeve Yerleşkesi Otoparkı'),
        (65, 'Çaldıran Devlet Hastanesi Otoparkı'),
        (65, 'Çatak Adliyesi Otoparkı'),
        (66, 'Bozok Üniversitesi Araştırma ve Uygulama Hastanesi Otoparkı'),
        (66, 'Boğazlıyan Adalet Sarayı Otoparkı'),
        (66, 'Yozgat Bozok Üniversitesi Erdoğan Akdağ Yerleşkesi Otoparkı'),
        (66, 'Yozgat Şehir Hastanesi Otoparkı'),
        (66, 'Yozgat Şehirlerarası Otobüs Terminali Otoparkı'),
        (67, 'Kdz. Ereğli Adalet Sarayı Otoparkı'),
        (67, 'Zonguldak Atatürk Devlet Hastanesi Otoparkı'),
        (67, 'Zonguldak Bülent Ecevit Üniversitesi Tıp Fakültesi Hastanesi Otoparkı'),
        (67, 'Zonguldak Bülent Ecevit Üniversitesi Çaycuma Kampüsü Otoparkı'),
        (67, 'Zonguldak Katlı Otoparkı'),
        (67, 'Zonguldak Otogarı Otoparkı'),
        (68, 'Aksaray Belediyesi Otoparkı'),
        (68, 'Aksaray Eğitim ve Araştırma Hastanesi Otoparkı'),
        (68, 'Aksaray Üniversitesi Otoparkı'),
        (68, 'Aksaray Şehirlerarası Otobüs Terminali Otoparkı'),
        (68, 'Ortaköy Devlet Hastanesi Otoparkı'),
        (69, 'Bayburt Belediye Binası Otoparkı'),
        (69, 'Bayburt Devlet Hastanesi Otoparkı'),
        (69, 'Bayburt Otogarı Otoparkı'),
        (69, 'Bayburt Üniversitesi Dede Korkut Kampüsü Otoparkı'),
        (70, 'Karaman Devlet Hastanesi Ek Binası Otoparkı'),
        (70, 'Karaman Katlı Otoparkı'),
        (70, 'Karaman Otogar Otoparkı'),
        (70, 'Karamanoğlu Mehmetbey Üniversitesi Yunus Emre Yerleşkesi Otoparkı'),
        (71, 'Keskin İlçe Devlet Hastanesi Otoparkı'),
        (71, 'Kırıkkale Adliye Otoparkı'),
        (71, 'Kırıkkale Üniversitesi Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı'),
        (71, 'Kırıkkale Üniversitesi Hastanesi Otoparkı'),
        (71, 'Kırıkkale Üniversitesi Kampüsü Otoparkı'),
        (71, 'Kırıkkale Şehirler Arası Otobüs Terminali Otoparkı'),
        (72, 'Batman Belediyesi Otoparkı'),
        (72, 'Batman Eğitim ve Araştırma Hastanesi Otoparkı'),
        (72, 'Batman Havalimanı Otoparkı'),
        (72, 'Batman Çok Katlı Otoparkı'),
        (72, 'Batman Üniversitesi Merkez Yerleşkesi Otoparkı'),
        (72, 'Batman İlçe Otogarı Otoparkı'),
        (73, 'Şırnak Devlet Hastanesi Otoparkı'),
        (73, 'Şırnak Üniversitesi Otoparkı'),
        (73, 'Şırnak Şehirlerarası Otobüs Terminali Otoparkı'),
        (73, 'Şırnak Şerafettin Elçi Havalimanı Otoparkı'),
        (74, 'Bartın Adliyesi Otoparkı'),
        (74, 'Bartın Devlet Hastanesi Otoparkı'),
        (74, 'Bartın Üniversitesi Otoparkı'),
        (74, 'Bartın Şehirlerarası Otobüs Terminali Otoparkı'),
        (75, 'Ardahan Devlet Hastanesi Otoparkı'),
        (75, 'Ardahan Üniversitesi Yenisey Kampüsü Otoparkı'),
        (75, 'Posof Devlet Hastanesi Otoparkı'),
        (75, 'Çıldır Otogarı Otoparkı'),
        (76, 'Iğdır Otogarı Otoparkı'),
        (76, 'Iğdır Üniversitesi Ağız ve Diş Sağlığı Merkezi Otoparkı'),
        (76, 'Iğdır Üniversitesi Bülent Yurtseven Yerleşkesi Otoparkı'),
        (76, 'Iğdır Şehit Bülent Aydın Havalimanı Otoparkı'),
        (77, 'Armutlu Belediyesi Otogarı Otoparkı'),
        (77, 'Armutlu İlçe Devlet Hastanesi Otoparkı'),
        (77, 'Yalova Eğitim ve Araştırma Hastanesi Otoparkı'),
        (77, 'Yalova Üniversitesi Merkez Yerleşkesi Otoparkı'),
        (78, 'Eskipazar Belediyesi Otoparkı'),
        (78, 'Eskipazar Devlet Hastanesi Otoparkı'),
        (78, 'Karabük Otogarı Otoparkı'),
        (78, 'Karabük Üniversitesi Otoparkı'),
        (78, 'Safranbolu Belediyesi Otoparkı'),
        (78, 'Safranbolu Devlet Hastanesi Otoparkı'),
        (79, 'Kilis 7 Aralık Üniversitesi Karataş Kampüsü Otoparkı'),
        (79, 'Kilis Adliyesi Otoparkı'),
        (79, 'Kilis Devlet Hastanesi Otoparkı'),
        (79, 'Kilis Otogarı Otoparkı'),
        (80, 'Bahçe Devlet Hastanesi Otoparkı'),
        (80, 'Bahçe Fizik Tedavi ve Rehabilitasyon Hastanesi Otoparkı'),
        (80, 'Osmaniye Adliyesi Otoparkı'),
        (80, 'Osmaniye Devlet Hastanesi Otoparkı'),
        (80, 'Osmaniye Korkut Ata Üniversitesi Karacaoğlan Yerleşkesi Otoparkı'),
        (80, 'Osmaniye Otogarı Otoparkı'),
        (81, 'Düzce Adalet Sarayı Otoparkı'),
        (81, 'Düzce Atatürk Devlet Hastanesi Otoparkı'),
        (81, 'Düzce Belediyesi Şehirlerarası Otobüs Terminali Otoparkı'),
        (81, 'Düzce Üniversitesi Konuralp Yerleşkesi Otoparkı'),
        (81, 'Düzce Üniversitesi Tıp Fakültesi Hastanesi Otoparkı'),
        (81, 'Hacı Bayramzade Kapalı Otoparkı')
   ) AS csv(plaka, ad) WHERE csv.plaka = o.sehir_id AND csv.ad = o.ad);

COMMIT;

-- Kontrol: bölge başına otopark sayısı
SELECT bolge, COUNT(*) AS otopark, COUNT(DISTINCT il) AS il, SUM(kapasite) AS toplam_kapasite
  FROM otopark_durumu GROUP BY bolge ORDER BY bolge;
