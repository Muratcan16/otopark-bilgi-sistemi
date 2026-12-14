# Otopark Verisi Hazırlama Rehberi

Her kişi kendi bölgesindeki illerin otoparklarını hazırlar.
Araç giriş/çıkış verisini **veritabanı ekibi (İrfan, Berk)** üretecek.
Biz sadece otoparkların **listesini ve özelliklerini** hazırlıyoruz.

> **Sadece kamuya ait otoparklar:** belediye otoparkları (katlı, açık, yol üstü), devlet hastaneleri,
> devlet üniversiteleri, otogarlar, garlar, havalimanları (DHMİ), adliye vb. kamu binaları.
> AVM, özel hastane, otel gibi **özel işletmeler eklenmez.**

## Kim hangi dosyayı hazırlıyor?

| Kişi     | Dosya(lar)                                                        |
|----------|-------------------------------------------------------------------|
| Muratcan | `database/seed/marmara.csv`, `database/seed/ege.csv`              |
| İrfan    | `database/seed/karadeniz.csv`                                     |
| Berk     | `database/seed/ic_anadolu.csv`, `database/seed/guneydogu.csv`     |
| Tunç     | `database/seed/dogu_anadolu.csv`, `database/seed/akdeniz.csv`     |

Herkes **sadece kendi dosyasını** değiştirir → Git'te çakışma olmaz.
Başlamak için `database/seed/ornek.csv` dosyasını kopyalayıp kendi bölgenin adıyla kaydet.

## Sütunlar

| Sütun            | Örnek                   | Kural                                                    |
|------------------|-------------------------|----------------------------------------------------------|
| `plaka`          | 61                      | İlin plaka kodu (aşağıdaki listede var)                  |
| `ad`             | Meydan Katlı Otoparkı   | Otoparkın adı                                            |
| `ilce`           | Ortahisar               | İlçe adı                                                 |
| `adres`          | Kemerkaya Mahallesi, Kahramanmaraş Caddesi, 61030 Ortahisar/Trabzon | Açık adres. Google Maps'te otoparka tıklayınca görünür |
| `enlem`          | 41.0050                 | Nokta ile, virgül değil                                  |
| `boylam`         | 39.7262                 | Nokta ile, virgül değil                                  |
| `kapasite`       | 350                     | Tam sayı. Yol üstü: 20–80, açık: 50–300, katlı: 200–600, şehir hastanesi: 1000+ |
| `tur`            | kapali                  | `acik`, `kapali`, `yol_ustu`                             |
| `profil`         | carsi                   | Aşağıdaki profillerden biri                              |
| `ucretsiz_dakika`| 15                      | Ücretsiz süre (dakika). Yoksa `0`                        |
| `ucret_1saat`    | 80                      | 0–1 saat ücreti (TL)                                     |
| `ucret_2saat`    | 110                     | 0–2 saat ücreti (TL)                                     |
| `ucret_4saat`    | 170                     | 0–4 saat ücreti (TL)                                     |
| `ucret_gunluk`   | 250                     | Gün boyu ücreti (TL)                                     |
| `abonman_aylik`  | 2500                    | Aylık abonman (TL). Yoksa `0`                            |
| `acilis_saati`   | 07:00                   | Açılış saati (`SS:DD`). 24 saat açıksa `00:00`            |
| `kapanis_saati`  | 23:00                   | Kapanış saati. 24 saat açıksa `24:00`                    |
| `hafta_sonu`     | acik                    | Hafta sonu açık mı: `acik` / `kapali`                    |
| `tarife_kaynagi` | tahmini                 | `gercek` (belediyenin yayınladığı tarife) ya da `tahmini` |

### Çalışma saatleri

Gerçek saat bilinmiyorsa profile göre:

| Profil                        | Açılış | Kapanış | Hafta sonu |
|-------------------------------|--------|---------|------------|
| `hastane`, `otogar_havalimani`, `konut` | 00:00 | 24:00 | acik |
| `is_merkezi` (belediye binası, adliye)  | 08:00 | 18:00 | kapali |
| `universite`                  | 07:00  | 22:00   | acik       |
| `carsi` (belediye otoparkı)   | 07:00  | 23:00   | acik       |

### Tarifeler

Ücretsiz otoparkta tüm ücret sütunları `0` olur.
Gerçek tarife bulunamazsa aşağıdaki **büyükşehir taban fiyatlarını** kullan (2026, TL).
Orta büyüklükteki illerde **×0.7**, küçük illerde **×0.5** ile çarpıp 5'e yuvarla.

| Otopark türü                 | 1 saat | 2 saat | 4 saat | Günlük | Abonman |
|------------------------------|--------|--------|--------|--------|---------|
| Belediye otoparkı (çarşı)    | 80     | 110    | 170    | 250    | 2500    |
| Belediye / adliye binası     | 50     | 70     | 100    | 150    | 1500    |
| Şehir hastanesi              | 35     | 45     | 60     | 90     | 1000    |
| Devlet / EAH hastanesi       | 30     | 40     | 50     | 70     | 800     |
| Üniversite                   | 20     | 30     | 40     | 60     | 500     |
| Otogar                       | 60     | 80     | 120    | 200    | 2000    |
| Havalimanı (bölgesel)        | 80     | 100    | 150    | 250    | 3000    |

Büyükşehir dışındaki devlet hastaneleri ve ilçe devlet hastaneleri **ücretsiz** kabul edilir.
Bu taban fiyatlar Bursa (BURPARK), Antalya Büyükşehir, Mersin, Sakarya Şehir Hastanesi ve Antalya Havalimanı'nın 2026 tarifelerinden türetildi.

### Profiller

Veritabanı ekibi, araçların ne zaman gelip ne kadar kalacağını bu alana göre belirler.

| Profil              | Ne zaman dolar?                     | Araç ne kadar kalır? |
|---------------------|-------------------------------------|----------------------|
| `hastane`           | 08:00–16:00                         | 1–3 saat             |
| `carsi`             | 09:00–19:00                         | 30 dk – 2 saat       |
| `is_merkezi`        | 07:30–09:30 gelir, akşam çıkar      | 8–9 saat             |
| `universite`        | 08:00–10:00                         | 4–8 saat             |
| `otogar_havalimani` | Gün boyu                            | 2 saat – 3 gün       |
| `konut`             | 18:00–22:00 gelir, sabah çıkar      | 10–14 saat           |

## Kaç otopark?

- ★ **Büyükşehir:** 10–15 otopark
- **Orta büyüklükte il:** 5–8 otopark
- **Küçük il:** 3–4 otopark

Her ilde **farklı profiller** olsun (en az bir hastane, bir belediye otoparkı). Hepsi `hastane` olursa canlı veri sıkıcı görünür.

> İstanbul (34) için veri **hazırlamıyoruz** — İSPARK API'sinden gelir. İzmir (35): İZELMAN açık verisindeki 75 otopark `ege.csv`'de,
> sensörlü 7'si API'den gelir. Gaziantep diğer iller gibi hazırlanır.

## Koordinat nasıl alınır?

1. Google Maps'te otoparkın (ya da hastane, otogar vb.) yerini bul
2. Üzerine **sağ tıkla** → en üstteki sayılara tıkla (ör. `41.0050, 39.7262`) → kopyalanır
3. İlk sayı `enlem`, ikinci sayı `boylam`

Gerçek yerler kullanın — haritada doğru yerde görünmesi sunumda çok fark yaratır.

## Excel ile çalışıyorsan

Kaydederken **"CSV UTF-8 (Virgülle ayrılmış)"** seç. Normal "CSV" seçersen Türkçe karakterler (ş, ğ, ı) bozulur.
Excel bazen ayırıcı olarak `;` kullanır — kaydettikten sonra dosyayı Not Defteri ile açıp virgül olduğunu kontrol et.

Alternatif: Dosyayı VS Code ya da Not Defteri ile doğrudan düzenlemek.

## Bölgeler ve iller

★ = Büyükşehir

### Marmara — Muratcan (11 il)
10 Balıkesir★ · 11 Bilecik · 16 Bursa★ · 17 Çanakkale · 22 Edirne · ~~34 İstanbul★~~ (API) · 39 Kırklareli · 41 Kocaeli★ · 54 Sakarya★ · 59 Tekirdağ★ · 77 Yalova

### Ege — Muratcan (8 il)
03 Afyonkarahisar · 09 Aydın★ · 20 Denizli★ · 35 İzmir★ (75 CSV + 7 API) · 43 Kütahya · 45 Manisa★ · 48 Muğla★ · 64 Uşak

### Karadeniz — İrfan (18 il)
05 Amasya · 08 Artvin · 14 Bolu · 19 Çorum · 28 Giresun · 29 Gümüşhane · 37 Kastamonu · 52 Ordu★ · 53 Rize · 55 Samsun★ · 57 Sinop · 60 Tokat · 61 Trabzon★ · 67 Zonguldak · 69 Bayburt · 74 Bartın · 78 Karabük · 81 Düzce

### İç Anadolu — Berk (13 il)
06 Ankara★ · 18 Çankırı · 26 Eskişehir★ · 38 Kayseri★ · 40 Kırşehir · 42 Konya★ · 50 Nevşehir · 51 Niğde · 58 Sivas · 66 Yozgat · 68 Aksaray · 70 Karaman · 71 Kırıkkale

### Güneydoğu Anadolu — Berk (9 il)
02 Adıyaman · 21 Diyarbakır★ · 27 Gaziantep★ · 47 Mardin★ · 56 Siirt · 63 Şanlıurfa★ · 72 Batman · 73 Şırnak · 79 Kilis

### Doğu Anadolu — Tunç (14 il)
04 Ağrı · 12 Bingöl · 13 Bitlis · 23 Elazığ · 24 Erzincan · 25 Erzurum★ · 30 Hakkari · 36 Kars · 44 Malatya★ · 49 Muş · 62 Tunceli · 65 Van★ · 75 Ardahan · 76 Iğdır

### Akdeniz — Tunç (8 il)
01 Adana★ · 07 Antalya★ · 15 Burdur · 31 Hatay★ · 32 Isparta · 33 Mersin★ · 46 Kahramanmaraş★ · 80 Osmaniye

## Bitince

```
git pull
git add database/seed/
git commit -m "Karadeniz otopark verisi eklendi"
git pull
git push
```
