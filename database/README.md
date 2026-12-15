# Veritabanı

Sorumlu: İrfan, Berk

PostgreSQL şeması, otopark listeleri (seed) ve canlı araç giriş/çıkış verisi.

## Durum

| İş | Sorumlu | Durum |
|----|---------|-------|
| 7 bölgenin otopark listesi (CSV) | Herkes | ✅ 648 otopark, 80 il (İstanbul API'den; İzmir'in 76'sı CSV'de, sensörlü 6'sı API'den) |
| `schema.sql`: tablolar | İrfan | ✅ |
| `yukle.sql`: CSV'leri veritabanına yükleme | İrfan | ✅ |
| Görünüm ve fonksiyonlar (ücret, eğilim, özet, PostGIS, geçmiş/tahmin, API, arama, tatiller, kalite kontrol) | İrfan | ✅ |
| Simülasyon: canlı araç giriş/çıkış verisi | Berk | Yapılacak → bkz. [Canlı veri](#canlı-veri-simülasyon-için) |
| Backend'i veritabanına bağlamak, API otoparkları (İSPARK 233 + İzmir 6) | Muratcan | ✅ 5 dakikada bir güncellenir → bkz. [Backend ile yapılan değişiklikler](#backend-ile-yapılan-değişiklikler-muratcan) |

## Kurulum (her bilgisayarda bir kez)

Python gerekmez: PostgreSQL, pgAdmin ve PostGIS yeterli.

1. **PostgreSQL'i kurun:** postgresql.org/download/windows adresinden. pgAdmin kurulumla birlikte gelir.
   Kurulumda belirlediğiniz şifreyi not alın.
   - **PostGIS:** Kurulumun sonunda açılan **Stack Builder**'da PostgreSQL sürümünüzü seçin →
     **Spatial Extensions** → **PostGIS 3.x Bundle** → kurun.
     Stack Builder hata verirse PostGIS kurulum dosyasını doğrudan
     download.osgeo.org/postgis/windows adresinden, PostgreSQL sürümünüzün klasöründen indirin.
   - Kurulu mu? pgAdmin'de: `SELECT default_version FROM pg_available_extensions WHERE name = 'postgis';`
     bir sürüm numarası döndürmeli. `schema.sql` eklentiyi veritabanında kendisi açar.
   - Arama için `pg_trgm` eklentisi de kullanılır; PostgreSQL ile birlikte gelir, ayrıca kurulmaz.
2. **Veritabanını açın:** pgAdmin → Servers → PostgreSQL → **Databases**'e sağ tık → Create → Database → ad: `otopark` → Save
3. **Tabloları kurun:** `otopark`'a sağ tık → **Query Tool** → klasör simgesi (Open File) → `database/schema.sql` → **F5**
4. **Otoparkları yükleyin:** aynı şekilde `database/yukle.sql` → **F5**
5. **Kontrol:** En altta 7 bölgelik bir tablo çıkmalı, toplam 648 otopark (API otoparkları backend çalışınca eklenir → 887).

`git pull` sonrası `schema.sql` değiştiyse 3. adımı, CSV'ler değiştiyse 4. adımı tekrarlayın. İki dosya da
tekrar çalıştırılabilir ve otopark numaralarını değiştirmez. `yukle.sql` sadece CSV'den **çıkarılmış**
otoparkları siler (API'den gelen İSPARK/İzmir otoparklarına dokunmaz).

### Kullanıcılar ve yetkiler

Backend ve simülasyon `postgres` yönetici hesabıyla değil, sınırlı yetkili kullanıcılarla bağlanır.
`schema.sql` iki yetki grubunu kurar:

| Grup | Ne yapabilir | Kim kullanır |
|------|--------------|--------------|
| `otopark_okuyucu` | Her şeyi okur, fonksiyonları çağırır. Hiçbir şeyi değiştiremez. | Backend |
| `otopark_simulasyon` | Okur + sadece `arac_hareketleri`'ne ekler. Doluluk tetikleyiciyle güncellenir. | Simülasyon |

Kendi bilgisayarınızda (bir kez, pgAdmin'de `otopark` → Query Tool) şifreli kullanıcı açın.
Şifreyi kendiniz belirleyin; GitHub'a yazmayın:

```sql
CREATE ROLE backend    LOGIN PASSWORD 'kendi-sifreniz' IN ROLE otopark_okuyucu;
CREATE ROLE simulasyon LOGIN PASSWORD 'kendi-sifreniz' IN ROLE otopark_simulasyon;
```

Python'dan bağlanmak için `.env` dosyasına (GitHub'a gitmez):

```
DATABASE_URL=postgresql://backend:kendi-sifreniz@localhost:5432/otopark
```

Şema değişiklikleri ve `simulasyonu_sifirla()` `postgres` hesabıyla yapılır.
Tablolarda satır düzeyinde güvenlik (RLS) açıktır: tabloları sadece bu iki grup (ve yönetici) görür.

## Supabase (ortak veritabanı)

Ekip aynı veritabanını kullansın diye veritabanı Supabase'de de kurulabilir. Herkes kendi bilgisayarına
PostgreSQL kurmak zorunda kalmaz. Supabase'de PostGIS ve pg_trgm hazırdır, ayrıca kurulmaz.

**Kurulum (bir kez, projeyi açan ya da yönetici şifresini bilen kişi):**

1. Supabase'de proje sayfası → üstteki **Connect** düğmesi → **Session pooler** bilgilerini not alın:
   host (`aws-…pooler.supabase.com`), port `5432`, database `postgres`, user `postgres.<proje-kodu>`.
   Şifre: proje açılırken belirlenen veritabanı şifresi (unutulduysa **Project Settings → Database → Reset password**).
2. pgAdmin → **Servers**'a sağ tık → **Register → Server**. **Name:** `Supabase`.
   **Connection:** yukarıdaki host, port, database, user ve şifre. **Parameters:** `SSL mode` = `require` → Save.
3. **Supabase → Databases → postgres** → Query Tool → `database/schema.sql` → **F5**, sonra `database/yukle.sql` → **F5**.
   Veritabanının adı Supabase'de `otopark` değil `postgres`'tir; dosyalar ikisinde de çalışır.
4. Aynı yerde kullanıcıları açın (şifreleri ekibe GitHub'dan değil, özelden iletin):

```sql
CREATE ROLE backend    LOGIN PASSWORD 'guclu-bir-sifre' IN ROLE otopark_okuyucu;
CREATE ROLE simulasyon LOGIN PASSWORD 'baska-bir-sifre' IN ROLE otopark_simulasyon;
```

**Bağlantı adresi** (backend ve simülasyonun `.env` dosyasına). Kullanıcı adının sonuna `.` + proje kodu eklenir:

```
DATABASE_URL=postgresql://backend.<proje-kodu>:sifre@aws-…pooler.supabase.com:5432/postgres?sslmode=require
```

**Ekip üyeleri:** Supabase'de **Organization → Team → Invite** ile davet edilen kişi, pgAdmin kurmadan
tarayıcıdan **SQL Editor** (sorgu) ve **Table Editor** (tablolar) ile çalışabilir.

**Güvenlik:** Supabase her tabloyu internete açık bir API'ye bağlar (`anon` / `authenticated` rolleri, sitenin
"anon key"i ile). `schema.sql` bu rollerin bütün yetkilerini kaldırır ve RLS'yi açar: site verisi sadece
backend üzerinden gelir. Supabase'in **Table Editor**'ında tablolar bu yüzden kilit simgesiyle görünür; bu normaldir.

**Ücretsiz plan sınırları:**

- **500 MB veritabanı.** `arac_hareketleri` 887 otoparkla günde ~30 MB büyür. 5 dakikalık kayıtlar
  7 gün tutulup eskisi saatliğe çevrilirse (bkz. [Bakım](#bakım-eski-kayıtların-özetlenmesi)) toplam ~300 MB'da kalır.
  Kullanım: **Project Settings → Usage**, ya da `SELECT pg_size_pretty(pg_database_size(current_database()));`
- Proje bir hafta hiç kullanılmazsa durdurulabilir; Supabase sayfasından **Restore** ile açılır, veri kaybolmaz.

## Tablolar

| Tablo | Ne tutar | Satır |
|-------|----------|-------|
| `bolgeler` | 7 coğrafi bölge | 7 |
| `sehirler` | 81 il. `plaka` birincil anahtar; `veri_kaynagi`: `api` (İstanbul, İzmir) / `simulasyon` | 81 |
| `otoparklar` | Otoparklar. Sütun adları CSV ile aynı (CSV'deki `plaka` → `sehir_id`) + `konum` (PostGIS, enlem/boylam'dan otomatik) | 648 CSV + 239 API = 887 |
| `arac_hareketleri` | 5 dakikalık giriş/çıkış özeti (simülasyon yazar) | büyür |
| `otopark_durumu` (görünüm) | `otoparklar` + `doluluk_orani`, `doluluk_durumu`, `bos_yer`, `egilim`, `acik_mi` + il ve bölge adı | — |
| `il_ozeti`, `bolge_ozeti` (görünüm) | İl ve bölge başına otopark sayısı, kapasite, boş yer, doluluk oranı | 79 / 7 |
| `arac_hareketleri_saatlik` | Eski hareketlerin saatlik özeti (`eski_hareketleri_ozetle()` doldurur) | büyür, yavaş |
| `resmi_tatiller` | Resmi tatiller ve arifeler (her yıl güncellenmeli) | 33 |

### `otoparklar` için kurallar

- **`id` = plaka × 1000 + sıra** (ör. Bursa'nın ilk otoparkı `16001`). Backend ve sitedeki favoriler bu numarayı kullanır.
  Numara bir kez verilir ve değişmez: aynı il + aynı ad = aynı otopark. Bir otoparkın adını değiştirirseniz yeni numara alır.
- **Canlı veri:** `dolu_sayisi` ve `son_guncelleme`. Backend bu ikisini okur. Elle değil, `arac_hareketleri` üzerinden güncellenir.
- **Saatler** `"SS:DD"` metni olarak tutulur; 24 saat açık = `00:00`–`24:00`.
- **`kaynak` / `dis_id`:** API'den gelen otoparklar için (`ispark`, `izmir`). Simülasyon otoparklarında `kaynak = 'simulasyon'`, `dis_id` boş. API otoparkları `api_otopark_guncelle()` ile yazılır.
- Veritabanı kuralları: doluluk 0 ile kapasite arasında olmalı, aynı ilde aynı ad iki kez olamaz, `id` ile `sehir_id` uyumlu olmalı.

## Canlı veri (simülasyon için)

Simülasyon **sadece `arac_hareketleri` tablosuna yazar.** Her otopark için her 5 dakikada bir satır:
o aralıkta kaç araç girdi, kaç araç çıktı. `otoparklar.dolu_sayisi` ve `son_guncelleme`
veritabanındaki tetikleyici sayesinde kendiliğinden güncellenir.

```sql
INSERT INTO arac_hareketleri (otopark_id, zaman, giris_sayisi, cikis_sayisi)
VALUES (61001, '2026-12-14 09:05+03', 12, 4);
-- 61001'in dolu_sayisi 8 artar, son_guncelleme 09:05 olur
```

- Doluluğu kapasitenin üstüne ya da sıfırın altına düşürecek bir satır **hata verir ve eklenmez**.
  Simülasyon önce mevcut `dolu_sayisi`'na bakmalı.
- Aynı otopark ve aynı `zaman` için ikinci satır eklenemez.
- Araçların ne zaman gelip ne kadar kalacağını `profil` belirler (bkz. [veri üretim rehberi](../docs/veri-uretim-rehberi.md#profiller)).
- Kapalı saatlerde giriş üretilmemeli; kapanışa kadar otopark boşalmalı. Açık mı diye
  `otopark_durumu.acik_mi`'ye bakın (çalışma saatleri, hafta sonu ve resmi tatiller dahil).
- Satırları **zaman sırasıyla** (eskiden yeniye) yazın: `son_guncelleme` eklenen son satırın zamanı olur.
- Yoğun saatler ve tahmin için geçmiş gerekir: simülasyon ilk çalıştığında geçmiş birkaç haftayı
  (ör. 28 gün) geçmiş tarihli satırlarla doldurabilir, sonra canlı devam eder. Doldururken her birkaç
  günde bir `SELECT eski_hareketleri_ozetle();` çağırın (simülasyon kullanıcısı da çağırabilir);
  yoksa 28 günün 5 dakikalık kaydı tek seferde ~600 MB eder ve Supabase'e sığmaz.
- Satır **silmeyin/değiştirmeyin**: doluluk geri alınmaz. Baştan başlamak için (yönetici hesabıyla):
  `SELECT simulasyonu_sifirla();`. Simülasyon otoparklarının bütün hareketlerini siler, dolulukları 0 yapar.
- Neden her araç ayrı satır değil: ~570 otopark için günde 1–2 milyon satır ederdi. 5 dakikalık özet
  günde ~165 bin satır eder ve geçmiş grafiği yine çizilebilir.

## Backend için

Doluluk oranı, doluluk durumu, boş yer sayısı, il ve bölge adıyla birlikte tek sorgu:

```sql
-- Bir ildeki otoparklar, en boştan en doluya
SELECT * FROM otopark_durumu WHERE sehir_id = 61 ORDER BY doluluk_orani;

-- Sadece dolmak üzere olanlar
SELECT * FROM otopark_durumu WHERE sehir_id = 61 AND doluluk_durumu = 'dolmak_uzere';
```

`doluluk_durumu` sitedeki renklerle aynı eşikleri kullanır: `bos` (%60 altı, yeşil),
`dolmak_uzere` (%60–89, sarı), `dolu` (%90 ve üstü, kırmızı). Eşikler değişecekse
`schema.sql`'deki görünümde değiştirilir. Kapalı (gri) durumu saate bağlı olduğu için backend hesaplar.

`egilim` son 30 dakikadaki giriş-çıkış farkını gösterir: `doluyor` (↑, net artış kapasitenin %2'si ya da fazlası),
`bosaliyor` (↓), `sabit` (→). Son 30 dakikada hiç kayıt yoksa `NULL` (ok gösterilmez).
`net_degisim_30dk` aynı sürede kaç araç arttığını/azaldığını verir.

```sql
-- Trabzon'da şu an dolmakta olan otoparklar
SELECT ad, doluluk_orani, net_degisim_30dk FROM otopark_durumu
 WHERE sehir_id = 61 AND egilim = 'doluyor';
```

### Ücret hesaplama

`ucret_hesapla(otopark_id, dakika)` kalınacak süre için ödenecek ücreti (TL) döndürür.
Kurallar sitedeki tarife tablosuyla aynıdır:

| Süre | Ücret |
|------|-------|
| Ücretsiz dakikaya kadar | 0 |
| 1 saate kadar / 2 saate kadar / 4 saate kadar | İlgili kademe |
| 4–24 saat | Günlük ücret |
| 24 saatten fazla | Her tam gün için günlük ücret + kalan süre kademeden (en fazla günlük) |

Tarifesi olmayan ya da bulunamayan otopark için `NULL` döner; eksi süre hata verir.

```sql
SELECT ucret_hesapla(61001, 150);   -- 2,5 saat -> 50

-- Trabzon'da 3,5 saat kalacağım: en ucuz otoparklar
SELECT ad, ucret_hesapla(id, 210) AS ucret
  FROM otopark_durumu WHERE sehir_id = 61
 ORDER BY ucret, ad;
```

### Açık / kapalı ve resmi tatiller

`otopark_durumu.acik_mi` otoparkın şu an açık olup olmadığını Türkiye saatiyle verir
(backend'deki `acik_mi` ile aynı kural: çalışma saatleri, hafta sonu, gece yarısını geçen saatler) **ve resmi tatilleri bilir**:
hafta sonu kapalı olan otoparklar (belediye binası, adliye) resmi tatillerde kapalı, arife günleri 13:00'ten sonra kapalıdır.
Backend'deki Python `acik_mi` tatilleri bilmez; veritabanına geçince `otopark_durumu.acik_mi` kullanılmalı.

Tatiller `resmi_tatiller` tablosunda (2026 ve 2027). Dini bayram tarihleri her yıl değiştiği için
**her yıl sonunda gelecek yılın tarihleri eklenmeli**; `veri_kontrol()` liste bitmeden 2 ay önce uyarır.

```sql
SELECT ad, acilis_saati, kapanis_saati FROM otopark_durumu WHERE sehir_id = 61 AND acik_mi;
```

### Yakındaki müsait otoparklar (PostGIS)

`yakindaki_otoparklar(otopark_id, yaricap_m, adet)` bir otoparkın çevresindeki, şu an **açık** ve
**dolu olmayan** otoparkları en yakından sıralar. Dolu bir otoparkın detayında "yakında boş yer var" önerisi için.
Kullanıcının konumu kullanılmaz (KVKK): mesafe iki otopark arasındadır.

```sql
SELECT * FROM yakindaki_otoparklar(61001);              -- 3 km içinde en fazla 5
SELECT * FROM yakindaki_otoparklar(61001, 5000, 3);     -- 5 km içinde en fazla 3
```

Dönen sütunlar: `id, ad, ilce, mesafe_m, doluluk_orani, doluluk_durumu, bos_yer, ucret_1saat, enlem, boylam`.

### Doluluk geçmişi, yoğun saatler ve tahmin

Geçmiş doluluk ayrıca saklanmaz; şu anki doluluktan geriye doğru araç hareketleri çıkarılarak hesaplanır.
Simülasyon birkaç gün veri üretmeden yoğun saatler boş, tahmin `NULL` döner.
`doluluk_gecmisi` 5 dakikalık kayıtları kullanır (son ~2 gün için); yoğun saatler ve tahmin saat başlarındaki
doluluğu kullanır (`saatlik_doluluk`), eski kayıtlar saatliğe çevrilse de çalışır.

```sql
-- Son 6 saatin doluluk eğrisi (detay ekranında çizgi grafik): zaman, dolu_sayisi, doluluk_orani
SELECT * FROM doluluk_gecmisi(61001, 6);

-- Son 7 günün saat başlarındaki doluluğu (haftalık grafik için)
SELECT * FROM saatlik_doluluk(61001, 7);

-- Yoğun saatler (Google'daki "popüler saatler" gibi): gun (1=Pzt ... 7=Paz), saat, ortalama_doluluk
SELECT * FROM yogun_saatler(61001) WHERE gun = 1;      -- son 28 günün pazartesileri

-- 1 saat sonra tahmini doluluk oranı (%)
SELECT tahmini_doluluk(61001, 60);
```

Tahmin kuralı: şu anki doluluk + (geçmişte hedef saatteki ortalama − geçmişte şu anki saatteki ortalama).
Yani "geçen haftalarda bu saatten o saate doluluk nasıl değiştiyse yine öyle değişir".

### API otoparkları (İSPARK, İzmir)

Backend API'den veri çektiğinde her otopark için `api_otopark_guncelle(...)` çağırır.
Tablolara doğrudan yazma yetkisi gerekmez (`otopark_okuyucu` kullanıcısıyla çalışır), simülasyon otoparklarına dokunamaz.

```sql
SELECT api_otopark_guncelle(
    'ispark',            -- kaynak: 'ispark' ya da 'izmir'
    '1234',              -- API'deki otopark numarası (dis_id)
    34,                  -- il plakası
    'Kadıköy Otoparkı',  -- ad
    40.99, 29.03,        -- enlem, boylam
    200,                 -- kapasite
    150,                 -- dolu araç sayısı (İSPARK boş yer verir: kapasite - boş yer)
    'Kadıköy',           -- ilçe (isteğe bağlı)
    'kapali'             -- tür: acik / kapali / yol_ustu (isteğe bağlı)
);  -- döner: otopark numarası (ör. 34001)
```

- Otopark yoksa ekler, varsa günceller; numara değişmez.
- Doluluk değişimini araç hareketi olarak yazar: API otoparkları da eğilim, geçmiş, yoğun saatler ve tahminden yararlanır.
- Kapasitesi 0 ya da boş gelen otopark atlanır (`NULL` döner). Aynı ilde aynı ad varsa adın sonuna API numarası eklenir.
- API otoparklarının tarifesi yoksa `ucret_hesapla` `NULL` döner; profil ve çalışma saati boşsa 24 saat açık sayılır.
- **İsteğe bağlı ek bilgiler** (adres, çalışma saatleri, ücretsiz dakika, tarife, geçici kapalı) adla verilir;
  NULL verilen alan değişmez. Backend'in kullandığı tam çağrı `backend/dis_api.py` → `GUNCELLE_SQL`:

```sql
SELECT api_otopark_guncelle(p_kaynak := 'ispark', p_dis_id := '3068', p_sehir_id := 34,
       p_ad := '15 Temmuz Şehitler Meydanı Zeminaltı Otoparkı', p_enlem := 41.0246, p_boylam := 29.0915,
       p_kapasite := 1029, p_dolu_sayisi := 767, p_ilce := 'Ümraniye', p_tur := 'kapali',
       p_acilis_saati := '00:00', p_kapanis_saati := '24:00', p_ucretsiz_dakika := 15,
       p_ucret_1saat := 110, p_ucret_2saat := 140, p_ucret_4saat := 170, p_ucret_gunluk := 370,
       p_abonman_aylik := 3500, p_tarife_kaynagi := 'gercek', p_gecici_kapali := FALSE);
```

  Ayrıntı: [Backend ile yapılan değişiklikler → 4](#4-schemasql-değişikliği-api_otopark_guncelle-genişletildi-14122026).

### Arama

`otopark_ara(metin, sehir_id, adet)` yazım hatasına ve Türkçe karakter eksikliğine dayanıklıdır (pg_trgm):

```sql
SELECT * FROM otopark_ara('kanuni hastne');            -- Trabzon Kanuni EAH
SELECT * FROM otopark_ara('ankra sehir hastanesi');    -- Ankara'nın iki şehir hastanesi
SELECT * FROM otopark_ara('otogar', 61);               -- sadece Trabzon'daki otogarlar
```

Aranan her kelime eşleşmeli; 2–3 harfli kelimeler kelime başıyla eşleşir ("uni" → üniversitesi);
"otogar" otobüs terminallerini, "havaalanı" havalimanlarını da bulur. Dönen sütunlar:
`id, ad, ilce, il, benzerlik, doluluk_durumu, bos_yer, acik_mi`.

### İl ve bölge özeti

```sql
SELECT * FROM il_ozeti WHERE plaka = 61;                         -- Trabzon'da kaç boş yer var
SELECT il, doluluk_orani FROM il_ozeti ORDER BY doluluk_orani DESC LIMIT 10;   -- en dolu iller
SELECT * FROM bolge_ozeti;                                        -- Türkiye geneli, bölge bölge
```

`doluluk_orani` = toplam dolu / toplam kapasite. Haritada illeri doluluğa göre renklendirmek için kullanılabilir.

## Veri kalitesi kontrolü

CSV'leri değiştirip `yukle.sql`'i çalıştırdıktan sonra:

```sql
SELECT * FROM veri_kontrol();
```

`hata` satırları düzeltilmeli; `uyari` satırlarına bakılmalı (doğru da olabilir, ör. yan yana iki gerçek otopark).
Kontrol edilenler: ücretsiz otoparkta ücretsiz dakika, fiyat sırası, ilçe alanına mahalle yazılması,
tamamı büyük harf isimler, ek bina/poliklinik kapasitesi, 300 m içinde aynı türde otopark (PostGIS),
belediye otoparkı olmayan iller, hiç otoparkı olmayan iller, 1 saattir güncellenmeyen API otoparkları,
bitmek üzere olan resmi tatil listesi.

## Bakım: eski kayıtların özetlenmesi

`arac_hareketleri` 887 otoparkla günde ~255 bin satır (~30 MB) büyür. **Günde bir kez** çalıştırın:

```sql
SELECT eski_hareketleri_ozetle();     -- 7 günden eski 5 dakikalık kayıtları saatliğe çevirir
```

Eski kayıtlar `arac_hareketleri_saatlik` tablosuna toplanır ve silinir (12 kat daha az yer). Geçmiş kaybolmaz,
doluluk, yoğun saatler ve tahmin etkilenmez. En az 2 gün verilebilir (`doluluk_gecmisi` son saatleri kullanır).

**Supabase'de kendiliğinden çalışsın:** **Database → Extensions** → `pg_cron`'u açın, sonra SQL Editor'da bir kez:

```sql
SELECT cron.schedule('hareketleri-ozetle', '0 3 * * *', 'SELECT eski_hareketleri_ozetle()');  -- her gece 06:00 (TSİ)
```

Tablo ya da sütun adı değişecekse veritabanı ekibine haber verin (ve tersi).

## Dosyalar

| Dosya | Ne işe yarar |
|-------|--------------|
| `schema.sql` | Tabloları, görünümleri, fonksiyonları ve yetkileri kurar |
| `yukle.sql` | 648 otoparkı yükler/günceller, CSV'den çıkarılanları siler. **Elle değiştirmeyin**, aşağıdaki script üretir |
| `seed/*.csv` | Bölgelerin otopark listeleri. Format: [veri üretim rehberi](../docs/veri-uretim-rehberi.md) |
| `araclar/bolge_olustur.py` | Bir bölgenin CSV'sini OpenStreetMap'ten üretir: `python database/araclar/bolge_olustur.py karadeniz` |
| `araclar/yukle_sql_olustur.py` | CSV'lerden `yukle.sql` üretir: `python database/araclar/yukle_sql_olustur.py` |

**Bir CSV'yi değiştirdiyseniz:** `yukle_sql_olustur.py`'yi çalıştırın, sonra `yukle.sql`'i pgAdmin'de F5 ile çalıştırın
ve ikisini birlikte commit'leyin.

## Seed verileri

| Dosya | Bölge | İl | Otopark | Hazırlayan |
|-------|-------|----|---------|------------|
| `marmara.csv` | Marmara | 10 | 85 | Muratcan |
| `ege.csv` | Ege | 8 | 136 | Muratcan (İzmir'in 76'sı İZELMAN açık verisinden) |
| `akdeniz.csv` | Akdeniz | 8 | 70 | Tunç |
| `dogu_anadolu.csv` | Doğu Anadolu | 14 | 81 | Tunç |
| `karadeniz.csv` | Karadeniz | 18 | 116 | İrfan |
| `ic_anadolu.csv` | İç Anadolu | 13 | 92 | Berk |
| `guneydogu.csv` | Güneydoğu Anadolu | 9 | 68 | Berk |

Konumlar OpenStreetMap'teki gerçek kamu yerlerinden alındı (© OpenStreetMap katkıcıları, ODbL).
**Kapasiteler ve fiyatlar tahminidir** (İzmir hariç, aşağıya bakın). İstanbul API'den geldiği için dahil değildir.
Gaziantep'in API'si bozuk olduğu için API şehirlerinden çıkarıldı; diğer iller gibi listede (`guneydogu.csv`).

## Backend ile yapılan değişiklikler (Muratcan)

Bu bölüm, backend tarafında veritabanında yapılanları özetler. `schema.sql`'deki değişiklik 4. maddede.

### 1. İzmir: 76 otopark CSV'de (`ege.csv`, plaka 35)

- Kaynak: **İZELMAN açık verisi** (İzmir Büyükşehir'in otopark şirketi, acikveri.bizizmir.com):
  yol kenarı (48), kapalı/katlı (23) ve açık alan (11) otopark listeleri = **82 otopark**. Konum, kapasite,
  mahalle, adres ve açılış/kapanış saatleri **gerçek**.
- **Fiyatlar:** 15 otoparkta İZELMAN'ın 2026 ücret tablosundan **gerçek** (`tarife_kaynagi = gercek`);
  kalanında rehberdeki belediye otoparkı taban fiyatı (tahmini). Profil: `carsi`.
- 82 otoparktan **sensörlü 6'sı CSV'ye konmadı**: onlar İzmir API'sinden canlı geliyor; CSV'de de olsalar
  sitede iki kez görünürlerdi. Eşleştirme konuma göre yapıldı (en yakın tek otopark, 2–43 m).
- **Hatay Pazar Yeri Katlı Otoparkı** başta sensörlüydü; belediye 15.12.2026'da API'de yayınlamayı bırakınca
  CSV'ye eklendi (`35082`, simülasyonla çalışır). Backend onu API'den almaz (`dis_api.py` → `IZMIR_ATLA`).
- Sonra `araclar/yukle_sql_olustur.py` ile `yukle.sql` yeniden üretildi ve çalıştırıldı.

### 2. API otoparkları: İSPARK (233) + İzmir (6) = 239 otopark

- `backend/dis_api.py` bunları **5 dakikada bir** `api_otopark_guncelle()` ile yazar (`backend` kullanıcısıyla).
  Otopark numaraları: İstanbul `34001–34233`; İzmir'in 6'sı `35076–35081`.
- `kaynak` = `ispark` / `izmir`, `dis_id` = API'deki numara (İSPARK `parkID`, İzmir `ufid`).
- İzmir API'sindeki adlar özensiz olduğu için ("08 Vasif Cinar Yol Kenarı Otopark") İZELMAN'daki resmi adlar
  kullanılır (`dis_api.py` → `IZMIR_OTOPARKLAR`).
- Doluluk değişimi araç hareketi olarak yazıldığından eğilim, geçmiş, yoğun saatler ve tahmin bu otoparklarda da çalışır.
- **`sehirler.veri_kaynagi`:** İstanbul ve İzmir `api` kaldı. İzmir artık karışık (6 API + 76 simülasyon);
  bir otoparkın canlı olup olmadığına **otopark düzeyinde `kaynak`** sütunundan bakılır, site de öyle yapar.

### 3. Gaziantep

API'si 12–14.12.2026 arası hep hata verdi. API şehirlerinden çıkarıldı; `schema.sql`'de zaten `'simulasyon'`.

### 4. `schema.sql` değişikliği: `api_otopark_guncelle()` genişletildi (14.12.2026)

Önceden API otoparkları "24 saat açık / fiyat bilgisi yok" görünüyordu. Değişenler:

- **Fonksiyona 12 isteğe bağlı parametre** eklendi (hepsi `DEFAULT NULL`, sona eklendi):
  `p_adres, p_acilis_saati, p_kapanis_saati, p_hafta_sonu, p_ucretsiz_dakika, p_ucret_1saat, p_ucret_2saat,
  p_ucret_4saat, p_ucret_gunluk, p_abonman_aylik, p_tarife_kaynagi, p_gecici_kapali`.
  **NULL gönderilen alan değişmez** (`COALESCE`), eski 10–11 parametreli çağrılar aynen çalışır.
- Parametre listesi değiştiği için eski sürüm `DROP FUNCTION` ile siliniyor (yoksa iki sürüm yan yana kalırdı);
  dosyanın sonundaki `GRANT/REVOKE` satırları yeni imzaya göre güncellendi (yine sadece `otopark_okuyucu`).
- **Yeni sütun `otoparklar.gecici_kapali`** (BOOLEAN, varsayılan FALSE): API'nin "şu an kapalı" dediği otopark
  (İSPARK `isOpen = 0`, İzmir `status <> 'Opened'`). Simülasyon otoparklarında hep FALSE.
- **`otopark_durumu`:** `gecici_kapali` sütunu eklendi; `acik_mi` = `NOT gecici_kapali AND acik_mi(saatler)`.
  Diğer fonksiyonlar (`yakindaki_otoparklar`, `otopark_ara`…) açık/kapalıyı görünümden okuduğu için kendiliğinden uyar.

Sonuç (backend 5 dakikada bir yazıyor):

| | İSPARK (233) | İzmir (6) |
|---|---|---|
| Tarife | 232 gerçek (İSPARK `ParkDetay`, günde bir kez çekilir); Gürpınar Balık Hali'nde sadece ticari araç fiyatı var → yok | 3 gerçek (İZELMAN 2026 ücret tablosu); tablosu olmayan 3 yol kenarı diğer İzmir yol kenarları gibi tahmini |
| Çalışma saati | 233 (`workHours`) | 6 (API `openingHours`) |
| Ücretsiz dakika | 233 (`freeTime`) | — |
| Adres | 233 | 6 (İZELMAN listesinden) |
| Geçici kapalı | API ne derse (değişken) | API ne derse (değişken) |

**Ekip için:** `git pull` sonrası `schema.sql`'i bir kez çalıştırın (pgAdmin → F5). Veri silinmez.

### Sayılar

| | Otopark |
|---|---|
| CSV (simülasyon) | 648 (80 il) |
| İSPARK (canlı) | 233 |
| İzmir API (canlı) | 6 |
| **Toplam** | **887** |

## Açık konular

- ~~`api_otopark_guncelle()` saat ve fiyat almıyor~~ → çözüldü, bkz. [4. madde](#4-schemasql-değişikliği-api_otopark_guncelle-genişletildi-14122026).
- ~~İzmir'in 3 yol kenarı sensörlü otoparkının tarifesi yok~~ → diğer İzmir yol kenarları gibi tahmini tarife verildi.
- **Belediye otoparkı (`carsi`):** 59 ilde yok (`veri_kontrol()` listeler). Rehber her ilde en az bir tane istiyor;
  OpenStreetMap'te bu illerde kayıtlı belediye otoparkı bulunamadı, elle eklenebilir.
- **`konut`:** Şemada tanımlı ama henüz bu profilde otopark yok.
- **Gaziantep:** API düzelirse `sehirler.veri_kaynagi` `'api'` yapılır, CSV'deki Gaziantep satırları çıkarılır.
