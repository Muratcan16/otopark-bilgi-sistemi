-- =============================================================================
-- Otopark Bilgi Sistemi - PostgreSQL şeması
-- Dosya: database/schema.sql      Sorumlu: Veritabanı ekibi (İrfan, Berk)
--
-- Gereken: PostgreSQL + PostGIS eklentisi (kurulum: database/README.md)
-- Çalıştırma: pgAdmin -> otopark veritabanı -> Query Tool -> bu dosya -> F5
-- Tekrar çalıştırılabilir: var olan tabloları ve verileri SİLMEZ.
--
-- Backend'in okuduğu alanlar (değiştirmeden önce backend'e haber verin):
--   otoparklar.*  (CSV sütunlarıyla aynı adlar)
--   otoparklar.dolu_sayisi, otoparklar.son_guncelleme   -> canlı doluluk
--   otoparklar.id  -> plaka x 1000 + sıra (ör. 16001); sitedeki favoriler bu numarayı kullanır
-- =============================================================================

BEGIN;

-- PostGIS: otoparklar arası mesafe sorguları için (bkz. 10. bölüm)
-- pg_trgm: yazım hatasına dayanıklı arama için (bkz. 14. bölüm). PostgreSQL ile birlikte gelir, ayrıca kurulmaz.
-- Supabase'de eklentiler 'extensions' şemasına kurulur (Supabase'in önerisi); kendi bilgisayarınızda public'e.
DO $$
DECLARE
    sema TEXT := CASE WHEN EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'extensions')
                      THEN 'extensions' ELSE 'public' END;
BEGIN
    EXECUTE format('CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA %I', sema);
    EXECUTE format('CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA %I', sema);
END
$$;
SET LOCAL search_path = public, extensions;   -- bu dosya çalışırken eklenti fonksiyonları bulunsun

-- -----------------------------------------------------------------------------
-- 1) BÖLGELER (7 coğrafi bölge)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS bolgeler (
    id  SMALLINT PRIMARY KEY,
    ad  TEXT NOT NULL UNIQUE
);

INSERT INTO bolgeler (id, ad) VALUES
    (1, 'Marmara'), (2, 'Ege'), (3, 'Akdeniz'), (4, 'İç Anadolu'),
    (5, 'Karadeniz'), (6, 'Doğu Anadolu'), (7, 'Güneydoğu Anadolu')
ON CONFLICT (id) DO NOTHING;

-- -----------------------------------------------------------------------------
-- 2) ŞEHİRLER (81 il; plaka kodu = birincil anahtar)
--    veri_kaynagi: 'api' = belediye API'si, 'simulasyon' = bizim ürettiğimiz veri
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS sehirler (
    plaka         SMALLINT PRIMARY KEY CHECK (plaka BETWEEN 1 AND 81),
    ad            TEXT NOT NULL UNIQUE,
    bolge_id      SMALLINT NOT NULL REFERENCES bolgeler(id),
    veri_kaynagi  TEXT NOT NULL DEFAULT 'simulasyon' CHECK (veri_kaynagi IN ('api', 'simulasyon'))
);

INSERT INTO sehirler (plaka, ad, bolge_id, veri_kaynagi) VALUES
    ( 1,'Adana',3,'simulasyon'), ( 2,'Adıyaman',7,'simulasyon'), ( 3,'Afyonkarahisar',2,'simulasyon'),
    ( 4,'Ağrı',6,'simulasyon'), ( 5,'Amasya',5,'simulasyon'), ( 6,'Ankara',4,'simulasyon'),
    ( 7,'Antalya',3,'simulasyon'), ( 8,'Artvin',5,'simulasyon'), ( 9,'Aydın',2,'simulasyon'),
    (10,'Balıkesir',1,'simulasyon'), (11,'Bilecik',1,'simulasyon'), (12,'Bingöl',6,'simulasyon'),
    (13,'Bitlis',6,'simulasyon'), (14,'Bolu',5,'simulasyon'), (15,'Burdur',3,'simulasyon'),
    (16,'Bursa',1,'simulasyon'), (17,'Çanakkale',1,'simulasyon'), (18,'Çankırı',4,'simulasyon'),
    (19,'Çorum',5,'simulasyon'), (20,'Denizli',2,'simulasyon'), (21,'Diyarbakır',7,'simulasyon'),
    (22,'Edirne',1,'simulasyon'), (23,'Elazığ',6,'simulasyon'), (24,'Erzincan',6,'simulasyon'),
    (25,'Erzurum',6,'simulasyon'), (26,'Eskişehir',4,'simulasyon'),
    (27,'Gaziantep',7,'simulasyon'),  -- API bozuk; düzelince 'api' yapılabilir
    (28,'Giresun',5,'simulasyon'), (29,'Gümüşhane',5,'simulasyon'), (30,'Hakkari',6,'simulasyon'),
    (31,'Hatay',3,'simulasyon'), (32,'Isparta',3,'simulasyon'), (33,'Mersin',3,'simulasyon'),
    (34,'İstanbul',1,'api'), (35,'İzmir',2,'api'),
    (36,'Kars',6,'simulasyon'), (37,'Kastamonu',5,'simulasyon'), (38,'Kayseri',4,'simulasyon'),
    (39,'Kırklareli',1,'simulasyon'), (40,'Kırşehir',4,'simulasyon'), (41,'Kocaeli',1,'simulasyon'),
    (42,'Konya',4,'simulasyon'), (43,'Kütahya',2,'simulasyon'), (44,'Malatya',6,'simulasyon'),
    (45,'Manisa',2,'simulasyon'), (46,'Kahramanmaraş',3,'simulasyon'), (47,'Mardin',7,'simulasyon'),
    (48,'Muğla',2,'simulasyon'), (49,'Muş',6,'simulasyon'), (50,'Nevşehir',4,'simulasyon'),
    (51,'Niğde',4,'simulasyon'), (52,'Ordu',5,'simulasyon'), (53,'Rize',5,'simulasyon'),
    (54,'Sakarya',1,'simulasyon'), (55,'Samsun',5,'simulasyon'), (56,'Siirt',7,'simulasyon'),
    (57,'Sinop',5,'simulasyon'), (58,'Sivas',4,'simulasyon'), (59,'Tekirdağ',1,'simulasyon'),
    (60,'Tokat',5,'simulasyon'), (61,'Trabzon',5,'simulasyon'), (62,'Tunceli',6,'simulasyon'),
    (63,'Şanlıurfa',7,'simulasyon'), (64,'Uşak',2,'simulasyon'), (65,'Van',6,'simulasyon'),
    (66,'Yozgat',4,'simulasyon'), (67,'Zonguldak',5,'simulasyon'), (68,'Aksaray',4,'simulasyon'),
    (69,'Bayburt',5,'simulasyon'), (70,'Karaman',4,'simulasyon'), (71,'Kırıkkale',4,'simulasyon'),
    (72,'Batman',7,'simulasyon'), (73,'Şırnak',7,'simulasyon'), (74,'Bartın',5,'simulasyon'),
    (75,'Ardahan',6,'simulasyon'), (76,'Iğdır',6,'simulasyon'), (77,'Yalova',1,'simulasyon'),
    (78,'Karabük',5,'simulasyon'), (79,'Kilis',7,'simulasyon'), (80,'Osmaniye',3,'simulasyon'),
    (81,'Düzce',5,'simulasyon')
ON CONFLICT (plaka) DO NOTHING;

-- -----------------------------------------------------------------------------
-- 3) OTOPARKLAR
--    Sütun adları CSV ile aynıdır (CSV'deki "plaka" -> burada "sehir_id").
--    id: plaka x 1000 + sıra (ör. Bursa'nın 1. otoparkı = 16001). Yükleme script'i verir,
--        bir kez verilen numara değişmez (aynı il + aynı ad = aynı otopark).
--    kaynak/dis_id: API'den gelen otoparklar için (İSPARK, İzmir). Simülasyonda boş kalır.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS otoparklar (
    id               INTEGER PRIMARY KEY,
    sehir_id         SMALLINT NOT NULL REFERENCES sehirler(plaka),
    ad               TEXT NOT NULL,
    ilce             TEXT,
    adres            TEXT,
    enlem            DOUBLE PRECISION NOT NULL CHECK (enlem  BETWEEN 35.5 AND 42.5),
    boylam           DOUBLE PRECISION NOT NULL CHECK (boylam BETWEEN 25.5 AND 45.0),
    kapasite         INTEGER NOT NULL CHECK (kapasite > 0),
    tur              TEXT CHECK (tur IN ('acik', 'kapali', 'yol_ustu')),
    profil           TEXT CHECK (profil IN ('hastane', 'carsi', 'is_merkezi', 'universite', 'otogar_havalimani', 'konut')),

    -- Tarife (TL, tam sayı). Ücretsiz otoparkta hepsi 0.
    ucretsiz_dakika  SMALLINT NOT NULL DEFAULT 0 CHECK (ucretsiz_dakika >= 0),
    ucret_1saat      INTEGER CHECK (ucret_1saat   >= 0),
    ucret_2saat      INTEGER CHECK (ucret_2saat   >= 0),
    ucret_4saat      INTEGER CHECK (ucret_4saat   >= 0),
    ucret_gunluk     INTEGER CHECK (ucret_gunluk  >= 0),
    abonman_aylik    INTEGER CHECK (abonman_aylik >= 0),
    tarife_kaynagi   TEXT CHECK (tarife_kaynagi IN ('gercek', 'tahmini')),

    -- Çalışma saatleri "SS:DD" metni olarak tutulur (24 saat açık = 00:00-24:00).
    -- TIME tipi kullanılmadı: Python 24:00'ı saat olarak tanımıyor, backend metin karşılaştırıyor.
    acilis_saati     TEXT CHECK (acilis_saati  ~ '^([01][0-9]|2[0-3]):[0-5][0-9]$'),
    kapanis_saati    TEXT CHECK (kapanis_saati ~ '^(([01][0-9]|2[0-3]):[0-5][0-9]|24:00)$'),
    hafta_sonu       TEXT CHECK (hafta_sonu IN ('acik', 'kapali')),

    -- Verinin kaynağı
    kaynak           TEXT NOT NULL DEFAULT 'simulasyon' CHECK (kaynak IN ('simulasyon', 'ispark', 'izmir')),
    dis_id           TEXT,

    -- Canlı veri (backend bu ikisini okur)
    dolu_sayisi      INTEGER NOT NULL DEFAULT 0,
    son_guncelleme   TIMESTAMPTZ NOT NULL DEFAULT now(),

    CONSTRAINT otopark_numarasi_ile_uyumlu CHECK (id / 1000 = sehir_id),
    CONSTRAINT dolu_sayisi_kapasiteyi_gecemez CHECK (dolu_sayisi BETWEEN 0 AND kapasite),
    CONSTRAINT ayni_ilde_ayni_ad_olmaz UNIQUE (sehir_id, ad),
    CONSTRAINT api_kaydi_tekil UNIQUE (kaynak, dis_id)
);

CREATE INDEX IF NOT EXISTS idx_otoparklar_sehir ON otoparklar (sehir_id);

-- Konum (PostGIS): enlem/boylam'dan kendiliğinden hesaplanır, elle yazılmaz.
-- geography tipi mesafeyi metre olarak verir.
ALTER TABLE otoparklar ADD COLUMN IF NOT EXISTS konum geography(Point, 4326)
    GENERATED ALWAYS AS (ST_SetSRID(ST_MakePoint(boylam, enlem), 4326)::geography) STORED;
CREATE INDEX IF NOT EXISTS idx_otoparklar_konum ON otoparklar USING GIST (konum);

-- Geçici kapalı: API'nin "şu an kapalı" dediği otopark (İSPARK isOpen = 0, İzmir status <> 'Opened').
-- Çalışma saatinden bağımsızdır; otopark_durumu.acik_mi bunu da hesaba katar. Simülasyonda hep FALSE.
ALTER TABLE otoparklar ADD COLUMN IF NOT EXISTS gecici_kapali BOOLEAN NOT NULL DEFAULT FALSE;

-- -----------------------------------------------------------------------------
-- 4) ARAÇ HAREKETLERİ (5 dakikalık özet)
--    Her otopark için her 5 dakikada bir satır: o aralıkta kaç araç girdi, kaç araç çıktı.
--    Her aracı ayrı satır yazmak günde 1-2 milyon satır eder; özet ~10 kat daha azdır.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS arac_hareketleri (
    id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    otopark_id    INTEGER NOT NULL REFERENCES otoparklar(id) ON DELETE CASCADE,
    zaman         TIMESTAMPTZ NOT NULL,                       -- 5 dakikalık aralığın sonu
    giris_sayisi  INTEGER NOT NULL DEFAULT 0 CHECK (giris_sayisi >= 0),
    cikis_sayisi  INTEGER NOT NULL DEFAULT 0 CHECK (cikis_sayisi >= 0),
    CONSTRAINT ayni_aralik_iki_kez_yazilmaz UNIQUE (otopark_id, zaman)
);

-- -----------------------------------------------------------------------------
-- 5) OTOMATİK DOLULUK GÜNCELLEMESİ
--    arac_hareketleri'ne satır eklenince otoparklar.dolu_sayisi ve son_guncelleme
--    kendiliğinden güncellenir. Simülasyon sadece arac_hareketleri'ne yazar.
--    Kapasiteyi aşan ya da eksiye düşen bir kayıt hata verir ve eklenmez.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION doluluk_guncelle() RETURNS TRIGGER
SECURITY DEFINER SET search_path = public AS $$
BEGIN
    UPDATE otoparklar
       SET dolu_sayisi    = dolu_sayisi + NEW.giris_sayisi - NEW.cikis_sayisi,
           son_guncelleme = NEW.zaman
     WHERE id = NEW.otopark_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_doluluk_guncelle ON arac_hareketleri;
CREATE TRIGGER trg_doluluk_guncelle
    AFTER INSERT ON arac_hareketleri
    FOR EACH ROW EXECUTE FUNCTION doluluk_guncelle();

-- -----------------------------------------------------------------------------
-- 5b) RESMİ TATİLLER
--    Hafta sonu kapalı olan otoparklar (belediye binası, adliye) resmi tatillerde de kapalıdır;
--    arife günleri (yarim_gun) 13:00'ten sonra kapalıdır. acik_mi bu tabloyu kullanır.
--    Dini bayramların tarihi her yıl değişir: her yıl sonunda gelecek yılın tarihleri eklenmelidir
--    (veri_kontrol() liste bitmek üzereyken uyarır). Kaynak: Diyanet / Resmî Gazete takvimi.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS resmi_tatiller (
    tarih      DATE PRIMARY KEY,
    ad         TEXT NOT NULL,
    yarim_gun  BOOLEAN NOT NULL DEFAULT FALSE      -- arife: 13:00'ten sonra tatil
);

INSERT INTO resmi_tatiller (tarih, ad, yarim_gun) VALUES
    ('2026-01-01', 'Yılbaşı', FALSE),
    ('2026-03-19', 'Ramazan Bayramı Arifesi', TRUE),
    ('2026-03-20', 'Ramazan Bayramı 1. Gün', FALSE),
    ('2026-03-21', 'Ramazan Bayramı 2. Gün', FALSE),
    ('2026-03-22', 'Ramazan Bayramı 3. Gün', FALSE),
    ('2026-04-23', 'Ulusal Egemenlik ve Çocuk Bayramı', FALSE),
    ('2026-05-01', 'Emek ve Dayanışma Günü', FALSE),
    ('2026-05-19', 'Atatürk''ü Anma, Gençlik ve Spor Bayramı', FALSE),
    ('2026-05-26', 'Kurban Bayramı Arifesi', TRUE),
    ('2026-05-27', 'Kurban Bayramı 1. Gün', FALSE),
    ('2026-05-28', 'Kurban Bayramı 2. Gün', FALSE),
    ('2026-05-29', 'Kurban Bayramı 3. Gün', FALSE),
    ('2026-05-30', 'Kurban Bayramı 4. Gün', FALSE),
    ('2026-07-15', 'Demokrasi ve Millî Birlik Günü', FALSE),
    ('2026-08-30', 'Zafer Bayramı', FALSE),
    ('2026-10-28', 'Cumhuriyet Bayramı Arifesi', TRUE),
    ('2026-10-29', 'Cumhuriyet Bayramı', FALSE),
    ('2027-01-01', 'Yılbaşı', FALSE),
    ('2027-03-08', 'Ramazan Bayramı Arifesi', TRUE),
    ('2027-03-09', 'Ramazan Bayramı 1. Gün', FALSE),
    ('2027-03-10', 'Ramazan Bayramı 2. Gün', FALSE),
    ('2027-03-11', 'Ramazan Bayramı 3. Gün', FALSE),
    ('2027-04-23', 'Ulusal Egemenlik ve Çocuk Bayramı', FALSE),
    ('2027-05-01', 'Emek ve Dayanışma Günü', FALSE),
    ('2027-05-15', 'Kurban Bayramı Arifesi', TRUE),
    ('2027-05-16', 'Kurban Bayramı 1. Gün', FALSE),
    ('2027-05-17', 'Kurban Bayramı 2. Gün', FALSE),
    ('2027-05-18', 'Kurban Bayramı 3. Gün', FALSE),
    ('2027-05-19', 'Kurban Bayramı 4. Gün ve Gençlik ve Spor Bayramı', FALSE),
    ('2027-07-15', 'Demokrasi ve Millî Birlik Günü', FALSE),
    ('2027-08-30', 'Zafer Bayramı', FALSE),
    ('2027-10-28', 'Cumhuriyet Bayramı Arifesi', TRUE),
    ('2027-10-29', 'Cumhuriyet Bayramı', FALSE)
ON CONFLICT (tarih) DO NOTHING;

-- -----------------------------------------------------------------------------
-- 6) HAZIR GÖRÜNÜM: doluluk oranı, doluluk durumu, açık/kapalı ve il/bölge adıyla birlikte otoparklar
--    Backend isterse doğrudan bunu okuyabilir:  SELECT * FROM otopark_durumu;
--
--    doluluk_durumu (README'deki renk eşikleri, tek yerde tanımlı):
--      'bos'          -> %60'ın altı        (yeşil)
--      'dolmak_uzere' -> %60 - %89          (sarı)
--      'dolu'         -> %90 ve üstü        (kırmızı)
--    acik_mi: otopark şu an açık mı (Türkiye saatiyle; backend'deki kural + resmi tatiller).
--
--    egilim (son 30 dakikadaki giriş - çıkış farkına göre):
--      'doluyor'   -> net artış kapasitenin %2'si ya da daha fazla   (↑)
--      'bosaliyor' -> net azalış kapasitenin %2'si ya da daha fazla  (↓)
--      'sabit'     -> arada                                         (→)
--      NULL        -> son 30 dakikada hiç hareket kaydı yok (ok gösterilmez)
--    "Son 30 dakika" otoparkın en son verisine (son_guncelleme) göre sayılır; böylece
--    simülasyon geçmiş tarihli veri üretse de doğru çalışır.
--
--    Görünümler her çalıştırmada silinip yeniden kurulur (veri tutmazlar, kayıp olmaz).
--    konum sütunu bilerek görünüme alınmadı: API çıktısında okunamaz bir ikili veri olurdu.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION acik_mi(p_acilis TEXT, p_kapanis TEXT, p_hafta_sonu TEXT,
                                   p_zaman TIMESTAMPTZ DEFAULT now())
RETURNS BOOLEAN AS $$
    SELECT CASE
        WHEN EXTRACT(ISODOW FROM yerel) >= 6 AND COALESCE(p_hafta_sonu, 'acik') <> 'acik' THEN FALSE
        -- Hafta sonu kapalı olanlar resmi tatilde de kapalı; arifede 13:00'ten sonra kapalı
        WHEN COALESCE(p_hafta_sonu, 'acik') <> 'acik' AND r.tarih IS NOT NULL
             AND (NOT r.yarim_gun OR saat >= '13:00') THEN FALSE
        WHEN COALESCE(p_acilis, '00:00') = '00:00' AND COALESCE(p_kapanis, '24:00') = '24:00' THEN TRUE
        WHEN p_acilis <= p_kapanis THEN saat >= p_acilis AND saat < p_kapanis
        ELSE saat >= p_acilis OR saat < p_kapanis           -- gece yarısını geçen saatler (ör. 18:00-02:00)
    END
    FROM (SELECT p_zaman AT TIME ZONE 'Europe/Istanbul' AS yerel,
                 to_char(p_zaman AT TIME ZONE 'Europe/Istanbul', 'HH24:MI') AS saat) t
    LEFT JOIN resmi_tatiller r ON r.tarih = (t.yerel)::date;
$$ LANGUAGE sql STABLE;

DROP VIEW IF EXISTS otopark_durumu CASCADE;   -- il_ozeti ve bolge_ozeti aşağıda yeniden kurulur

CREATE VIEW otopark_durumu AS
SELECT o.id, o.sehir_id, o.ad, o.ilce, o.adres, o.enlem, o.boylam, o.kapasite, o.tur, o.profil,
       o.ucretsiz_dakika, o.ucret_1saat, o.ucret_2saat, o.ucret_4saat, o.ucret_gunluk, o.abonman_aylik,
       o.tarife_kaynagi, o.acilis_saati, o.kapanis_saati, o.hafta_sonu, o.kaynak, o.dis_id,
       o.dolu_sayisi, o.son_guncelleme, o.gecici_kapali,
       s.ad AS il,
       b.id AS bolge_id,
       b.ad AS bolge,
       ROUND(o.dolu_sayisi * 100.0 / o.kapasite, 1) AS doluluk_orani,
       CASE
           WHEN o.dolu_sayisi * 100.0 / o.kapasite >= 90 THEN 'dolu'
           WHEN o.dolu_sayisi * 100.0 / o.kapasite >= 60 THEN 'dolmak_uzere'
           ELSE 'bos'
       END AS doluluk_durumu,
       o.kapasite - o.dolu_sayisi AS bos_yer,
       e.net AS net_degisim_30dk,
       CASE
           WHEN e.net IS NULL                       THEN NULL
           WHEN e.net * 100.0 / o.kapasite >= 2     THEN 'doluyor'
           WHEN e.net * 100.0 / o.kapasite <= -2    THEN 'bosaliyor'
           ELSE 'sabit'
       END AS egilim,
       (NOT o.gecici_kapali AND acik_mi(o.acilis_saati, o.kapanis_saati, o.hafta_sonu)) AS acik_mi
  FROM otoparklar o
  JOIN sehirler s ON s.plaka = o.sehir_id
  JOIN bolgeler b ON b.id = s.bolge_id
  LEFT JOIN LATERAL (
       SELECT SUM(h.giris_sayisi - h.cikis_sayisi)::INTEGER AS net
         FROM arac_hareketleri h
        WHERE h.otopark_id = o.id
          AND h.zaman > o.son_guncelleme - INTERVAL '30 minutes'
  ) e ON TRUE;

-- -----------------------------------------------------------------------------
-- 7) ÜCRET HESAPLAMA
--    ucret_hesapla(otopark_id, dakika) -> ödenecek ücret (TL)
--    Kurallar (sitedeki tarife tablosuyla aynı):
--      * Süre ücretsiz dakikayı geçmezse          -> 0
--      * 1 saate kadar / 2 saate kadar / 4 saate kadar -> ilgili kademe
--      * 4 saati geçerse (24 saate kadar)          -> günlük ücret
--      * 24 saati geçerse: her tam gün için günlük ücret + kalan süre kademeden
--        (kalan sürenin ücreti hiçbir zaman günlük ücreti geçmez)
--    Tarifesi olmayan otopark (ör. API'den gelen) ya da bulunamayan otopark -> NULL
--
--    Örnek: SELECT ucret_hesapla(61001, 150);   -- 2,5 saat
--    Örnek: bir ilde 3,5 saat için en ucuz otoparklar:
--      SELECT ad, ucret_hesapla(id, 210) AS ucret FROM otopark_durumu
--       WHERE sehir_id = 61 ORDER BY ucret, ad;
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION ucret_hesapla(p_otopark_id INTEGER, p_dakika INTEGER)
RETURNS INTEGER AS $$
DECLARE
    o            otoparklar%ROWTYPE;
    tam_gun      INTEGER;
    kalan        INTEGER;
    kalan_ucret  INTEGER;
BEGIN
    IF p_dakika IS NULL OR p_dakika < 0 THEN
        RAISE EXCEPTION 'Süre 0 ya da daha büyük olmalı (verilen: %)', p_dakika;
    END IF;

    SELECT * INTO o FROM otoparklar WHERE id = p_otopark_id;
    IF NOT FOUND OR o.ucret_1saat IS NULL THEN
        RETURN NULL;
    END IF;

    IF p_dakika <= o.ucretsiz_dakika THEN
        RETURN 0;
    END IF;

    tam_gun := p_dakika / 1440;
    kalan   := p_dakika % 1440;

    kalan_ucret := CASE
        WHEN kalan = 0    THEN 0
        WHEN kalan <= 60  THEN o.ucret_1saat
        WHEN kalan <= 120 THEN o.ucret_2saat
        WHEN kalan <= 240 THEN o.ucret_4saat
        ELSE o.ucret_gunluk
    END;

    RETURN tam_gun * o.ucret_gunluk + LEAST(kalan_ucret, o.ucret_gunluk);
END;
$$ LANGUAGE plpgsql STABLE;

-- -----------------------------------------------------------------------------
-- 8) İL VE BÖLGE ÖZETİ
--    "Trabzon'da şu an kaç boş yer var, ortalama doluluk ne?"
--    doluluk_orani toplam doluluk / toplam kapasitedir (büyük otoparklar daha çok etkiler).
--
--    Örnek: SELECT * FROM il_ozeti WHERE plaka = 61;
--    Örnek: SELECT * FROM il_ozeti ORDER BY doluluk_orani DESC LIMIT 10;   -- en dolu iller
-- -----------------------------------------------------------------------------
CREATE VIEW il_ozeti AS
SELECT sehir_id                                                  AS plaka,
       il,
       bolge_id,
       bolge,
       COUNT(*)                                                  AS otopark_sayisi,
       SUM(kapasite)                                             AS toplam_kapasite,
       SUM(dolu_sayisi)                                          AS toplam_dolu,
       SUM(bos_yer)                                              AS bos_yer,
       ROUND(SUM(dolu_sayisi) * 100.0 / SUM(kapasite), 1)        AS doluluk_orani,
       COUNT(*) FILTER (WHERE doluluk_durumu = 'bos')            AS bos_otopark,
       COUNT(*) FILTER (WHERE doluluk_durumu = 'dolmak_uzere')   AS dolmak_uzere_otopark,
       COUNT(*) FILTER (WHERE doluluk_durumu = 'dolu')           AS dolu_otopark,
       MAX(son_guncelleme)                                       AS son_guncelleme
  FROM otopark_durumu
 GROUP BY sehir_id, il, bolge_id, bolge;

CREATE VIEW bolge_ozeti AS
SELECT bolge_id,
       bolge,
       COUNT(DISTINCT sehir_id)                                  AS il_sayisi,
       COUNT(*)                                                  AS otopark_sayisi,
       SUM(kapasite)                                             AS toplam_kapasite,
       SUM(dolu_sayisi)                                          AS toplam_dolu,
       SUM(bos_yer)                                              AS bos_yer,
       ROUND(SUM(dolu_sayisi) * 100.0 / SUM(kapasite), 1)        AS doluluk_orani,
       COUNT(*) FILTER (WHERE doluluk_durumu = 'dolu')           AS dolu_otopark,
       MAX(son_guncelleme)                                       AS son_guncelleme
  FROM otopark_durumu
 GROUP BY bolge_id, bolge;

-- -----------------------------------------------------------------------------
-- 9) ESKİ HAREKETLERİN ÖZETLENMESİ (veritabanı büyümesin diye)
--    arac_hareketleri 5 dakikalık kayıt tutar (~165 bin satır, ~19 MB/gün). Belli bir günden eski
--    kayıtlar saatlik özete taşınır ve silinir; geçmiş bilgisi kaybolmaz, 12 kat yer kazanılır.
--    Doluluk (dolu_sayisi) etkilenmez: tetikleyici sadece EKLEMEDE çalışır.
--    Supabase ücretsiz planı 500 MB: 5 dakikalık kayıtlar 30 gün tutulursa sığmaz, 7 gün tutulursa sığar.
--
--    Kullanım:  SELECT eski_hareketleri_ozetle();      -- 7 günden eskiler (günde bir kez çalıştırın)
--               SELECT eski_hareketleri_ozetle(14);    -- 14 günden eskiler
--    En az 2 gün: doluluk_gecmisi() son saatlerin 5 dakikalık kayıtlarını okur.
--    yogun_saatler() ve tahmin saatlik veriyle çalışır, özetlemeden etkilenmez.
--    Simülasyon da çalıştırabilir (geçmişi doldururken arada çağırmak için). Dönen sayı: silinen kayıt sayısı.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS arac_hareketleri_saatlik (
    otopark_id    INTEGER NOT NULL REFERENCES otoparklar(id) ON DELETE CASCADE,
    saat          TIMESTAMPTZ NOT NULL,                       -- saatin başlangıcı (ör. 09:00)
    giris_sayisi  INTEGER NOT NULL DEFAULT 0 CHECK (giris_sayisi >= 0),
    cikis_sayisi  INTEGER NOT NULL DEFAULT 0 CHECK (cikis_sayisi >= 0),
    PRIMARY KEY (otopark_id, saat)
);

CREATE OR REPLACE FUNCTION eski_hareketleri_ozetle(p_gun INTEGER DEFAULT 7)
RETURNS INTEGER
SECURITY DEFINER SET search_path = public AS $$
DECLARE
    sinir   TIMESTAMPTZ := date_trunc('hour', now() - make_interval(days => p_gun));
    silinen INTEGER;
BEGIN
    IF p_gun IS NULL OR p_gun < 2 THEN
        RAISE EXCEPTION 'Gün sayısı en az 2 olmalı, doluluk geçmişi son saatlerin ayrıntılı kaydını kullanır (verilen: %)', p_gun;
    END IF;

    INSERT INTO arac_hareketleri_saatlik (otopark_id, saat, giris_sayisi, cikis_sayisi)
    SELECT otopark_id, date_trunc('hour', zaman - INTERVAL '1 second'),
           SUM(giris_sayisi), SUM(cikis_sayisi)
      FROM arac_hareketleri
     WHERE zaman <= sinir
     GROUP BY 1, 2
    ON CONFLICT (otopark_id, saat) DO UPDATE
       SET giris_sayisi = arac_hareketleri_saatlik.giris_sayisi + EXCLUDED.giris_sayisi,
           cikis_sayisi = arac_hareketleri_saatlik.cikis_sayisi + EXCLUDED.cikis_sayisi;

    DELETE FROM arac_hareketleri WHERE zaman <= sinir;
    GET DIAGNOSTICS silinen = ROW_COUNT;
    RETURN silinen;
END;
$$ LANGUAGE plpgsql;

-- Simülasyonu sıfırlama (deneme yaparken): simülasyon otoparklarının bütün araç hareketlerini siler,
-- dolulukları 0 yapar. API otoparkları ve otopark bilgileri etkilenmez. Sadece yönetici (postgres) çalıştırabilir.
-- Not: arac_hareketleri'nden elle satır SİLMEYİN; doluluk geri alınmaz, tutarsız kalır. Bunu kullanın.
--    Kullanım:  SELECT simulasyonu_sifirla();     -- dönen sayı: silinen 5 dakikalık kayıt sayısı
CREATE OR REPLACE FUNCTION simulasyonu_sifirla()
RETURNS INTEGER AS $$
DECLARE
    silinen INTEGER;
BEGIN
    DELETE FROM arac_hareketleri h USING otoparklar o
     WHERE o.id = h.otopark_id AND o.kaynak = 'simulasyon';
    GET DIAGNOSTICS silinen = ROW_COUNT;
    DELETE FROM arac_hareketleri_saatlik s USING otoparklar o
     WHERE o.id = s.otopark_id AND o.kaynak = 'simulasyon';
    UPDATE otoparklar SET dolu_sayisi = 0, son_guncelleme = now() WHERE kaynak = 'simulasyon';
    RETURN silinen;
END;
$$ LANGUAGE plpgsql;

-- -----------------------------------------------------------------------------
-- 10) YAKINDAKİ MÜSAİT OTOPARKLAR (PostGIS)
--    yakindaki_otoparklar(otopark_id, yaricap_m, adet)
--    Bir otoparkın çevresindeki, şu an AÇIK ve DOLU OLMAYAN otoparkları en yakından sıralar.
--    Kullanıcının konumu kullanılmaz (KVKK): mesafe iki otopark arasındadır.
--    Varsayılan: 3 km içinde en fazla 5 otopark.
--
--    Örnek: SELECT * FROM yakindaki_otoparklar(61001);
--    Örnek: SELECT * FROM yakindaki_otoparklar(61001, 5000, 3);   -- 5 km, en fazla 3
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION yakindaki_otoparklar(p_otopark_id INTEGER,
                                                p_yaricap_m  INTEGER DEFAULT 3000,
                                                p_adet       INTEGER DEFAULT 5)
RETURNS TABLE (id INTEGER, ad TEXT, ilce TEXT, mesafe_m INTEGER,
               doluluk_orani NUMERIC, doluluk_durumu TEXT, bos_yer INTEGER,
               ucret_1saat INTEGER, enlem DOUBLE PRECISION, boylam DOUBLE PRECISION)
SECURITY DEFINER SET search_path = public, extensions, pg_temp AS $$
    SELECT d.id, d.ad, d.ilce,
           ROUND(ST_Distance(merkez.konum, o.konum))::INTEGER AS mesafe_m,
           d.doluluk_orani, d.doluluk_durumu, d.bos_yer, d.ucret_1saat, d.enlem, d.boylam
      FROM otoparklar merkez
      JOIN otoparklar o
        ON o.id <> merkez.id
       AND ST_DWithin(o.konum, merkez.konum, p_yaricap_m)
      JOIN otopark_durumu d ON d.id = o.id
     WHERE merkez.id = p_otopark_id
       AND d.doluluk_durumu <> 'dolu'
       AND d.acik_mi
     ORDER BY ST_Distance(merkez.konum, o.konum)
     LIMIT p_adet;
$$ LANGUAGE sql STABLE;

-- -----------------------------------------------------------------------------
-- 11) DOLULUK GEÇMİŞİ, YOĞUN SAATLER VE TAHMİN
--    Geçmiş doluluk ayrıca saklanmaz: şu anki dolu_sayisi'ndan geriye doğru araç hareketleri
--    çıkarılarak her 5 dakikalık an için yeniden hesaplanır.
--
--    doluluk_gecmisi(otopark_id, saat)      -> son N saatin 5 dakikalık doluluk eğrisi (grafik için, en fazla ~2 gün)
--    saatlik_doluluk(otopark_id, gun)       -> son N günün saat başlarındaki doluluğu (saatlik özet dahil)
--    yogun_saatler(otopark_id, gun)         -> haftanın günü x saat ortalama doluluk ("Pzt 14:00'te %80")
--    tahmini_doluluk(otopark_id, dakika)    -> X dakika sonra tahmini doluluk oranı
--
--    Simülasyon en az birkaç gün veri üretmeden yoğun saatler ve tahmin boş/NULL döner.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION doluluk_gecmisi(p_otopark_id INTEGER, p_saat INTEGER DEFAULT 6)
RETURNS TABLE (zaman TIMESTAMPTZ, dolu_sayisi INTEGER, doluluk_orani NUMERIC) AS $$
    SELECT h.zaman,
           (o.dolu_sayisi - COALESCE(SUM(h.giris_sayisi - h.cikis_sayisi) OVER (
               ORDER BY h.zaman DESC ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING), 0))::INTEGER,
           ROUND((o.dolu_sayisi - COALESCE(SUM(h.giris_sayisi - h.cikis_sayisi) OVER (
               ORDER BY h.zaman DESC ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING), 0))
               * 100.0 / o.kapasite, 1)
      FROM otoparklar o
      JOIN arac_hareketleri h ON h.otopark_id = o.id
     WHERE o.id = p_otopark_id
       AND h.zaman > o.son_guncelleme - make_interval(hours => p_saat)
     ORDER BY h.zaman;
$$ LANGUAGE sql STABLE;

-- Her saatin sonundaki doluluk: 5 dakikalık kayıtlar ve saatlik özet birlikte toplanır,
-- şu anki dolu_sayisi'ndan geriye doğru çıkarılır. zaman = o saatin bittiği an (ör. 15:00 = 14:00-15:00 sonu).
CREATE OR REPLACE FUNCTION saatlik_doluluk(p_otopark_id INTEGER, p_gun INTEGER DEFAULT 28)
RETURNS TABLE (zaman TIMESTAMPTZ, dolu_sayisi INTEGER, doluluk_orani NUMERIC) AS $$
    WITH o AS (
        SELECT x.dolu_sayisi AS dolu, x.kapasite AS kap, x.son_guncelleme AS son,
               x.son_guncelleme - make_interval(days => p_gun) AS bas
          FROM otoparklar x WHERE x.id = p_otopark_id
    ),
    saatler AS (
        SELECT t.saat, SUM(t.net) AS net
          FROM (SELECT h.saat, h.giris_sayisi - h.cikis_sayisi AS net
                  FROM arac_hareketleri_saatlik h, o
                 WHERE h.otopark_id = p_otopark_id AND h.saat >= o.bas
                UNION ALL
                SELECT date_trunc('hour', h.zaman - INTERVAL '1 second'), h.giris_sayisi - h.cikis_sayisi
                  FROM arac_hareketleri h, o
                 WHERE h.otopark_id = p_otopark_id AND h.zaman > o.bas) t
         GROUP BY t.saat
    ),
    d AS (
        SELECT s.saat,
               o.dolu - COALESCE(SUM(s.net) OVER (ORDER BY s.saat DESC
                                   ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING), 0) AS dolu
          FROM saatler s, o
    )
    SELECT LEAST(d.saat + INTERVAL '1 hour', o.son), d.dolu::INTEGER, ROUND(d.dolu * 100.0 / o.kap, 1)
      FROM d, o
     ORDER BY 1;
$$ LANGUAGE sql STABLE;

-- gun: 1 = Pazartesi ... 7 = Pazar (Türkiye saatiyle). Saat başlarındaki doluluğun ortalaması.
CREATE OR REPLACE FUNCTION yogun_saatler(p_otopark_id INTEGER, p_gun INTEGER DEFAULT 28)
RETURNS TABLE (gun SMALLINT, saat SMALLINT, ortalama_doluluk NUMERIC, olcum_sayisi INTEGER) AS $$
    SELECT EXTRACT(ISODOW FROM g.zaman AT TIME ZONE 'Europe/Istanbul')::SMALLINT,
           EXTRACT(HOUR   FROM g.zaman AT TIME ZONE 'Europe/Istanbul')::SMALLINT,
           ROUND(AVG(g.doluluk_orani), 1),
           COUNT(*)::INTEGER
      FROM saatlik_doluluk(p_otopark_id, p_gun) g
     GROUP BY 1, 2
     ORDER BY 1, 2;
$$ LANGUAGE sql STABLE;

-- Tahmin = şu anki doluluk + (geçmişte hedef saatteki ortalama - geçmişte şu anki saatteki ortalama)
-- Yani "geçen haftalarda bu saatten o saate doluluk nasıl değiştiyse yine öyle değişir" varsayımı.
-- Yeterli geçmiş yoksa NULL döner.
CREATE OR REPLACE FUNCTION tahmini_doluluk(p_otopark_id INTEGER, p_dakika INTEGER DEFAULT 60,
                                           p_zaman TIMESTAMPTZ DEFAULT now())
RETURNS NUMERIC AS $$
    WITH y AS (SELECT * FROM yogun_saatler(p_otopark_id)),
         simdi AS (
             SELECT EXTRACT(ISODOW FROM p_zaman AT TIME ZONE 'Europe/Istanbul') AS gun,
                    EXTRACT(HOUR   FROM p_zaman AT TIME ZONE 'Europe/Istanbul') AS saat),
         hedef AS (
             SELECT EXTRACT(ISODOW FROM (p_zaman + make_interval(mins => p_dakika)) AT TIME ZONE 'Europe/Istanbul') AS gun,
                    EXTRACT(HOUR   FROM (p_zaman + make_interval(mins => p_dakika)) AT TIME ZONE 'Europe/Istanbul') AS saat)
    SELECT ROUND(LEAST(100, GREATEST(0,
               d.doluluk_orani + (yh.ortalama_doluluk - ys.ortalama_doluluk))), 1)
      FROM otopark_durumu d, simdi, hedef
      JOIN y ys ON TRUE
      JOIN y yh ON TRUE
     WHERE d.id = p_otopark_id
       AND ys.gun = simdi.gun AND ys.saat = simdi.saat
       AND yh.gun = hedef.gun AND yh.saat = hedef.saat;
$$ LANGUAGE sql STABLE;

-- -----------------------------------------------------------------------------
-- 12) API OTOPARKLARI (İSPARK, İzmir) İÇİN GÜNCELLEME
--    api_otopark_guncelle(kaynak, dis_id, sehir_id, ad, enlem, boylam, kapasite, dolu_sayisi, ...)
--    Backend API'den her veri çektiğinde her otopark için bu fonksiyonu çağırır:
--      * Otopark yoksa ekler (numara: plaka x 1000 + sıra, ör. 34001)
--      * Varsa bilgilerini günceller (numara değişmez)
--      * Doluluk değişimini araç hareketi olarak yazar; böylece API otoparkları da
--        eğilim, geçmiş grafiği, yoğun saatler ve tahminden yararlanır
--    Döner: otoparkın numarası. Kapasite 0 ya da boşsa otopark atlanır ve NULL döner.
--    İSPARK "boş yer" verir: dolu_sayisi = kapasite - bos_yer olarak gönderin.
--    SECURITY DEFINER: backend (otopark_okuyucu) tablolara yazma yetkisi olmadan sadece
--    bu fonksiyonla API otoparklarını güncelleyebilir; simülasyon otoparklarına dokunamaz.
--
--    Örnek: SELECT api_otopark_guncelle('ispark', '1234', 34, 'Kadıköy Otoparkı',
--                                       40.99, 29.03, 200, 150, 'Kadıköy', 'kapali');
--
--    İsteğe bağlı ek bilgiler (Muratcan, 14.12.2026): adres, çalışma saatleri, ücretsiz dakika, tarife,
--    hafta sonu ve geçici kapalı. NULL gönderilen alan DEĞİŞMEZ (mevcut değer korunur), bu yüzden eski
--    çağrılar aynen çalışır. Adla vermek en okunaklısı:
--      SELECT api_otopark_guncelle(p_kaynak := 'ispark', p_dis_id := '1234', ..., p_dolu_sayisi := 150,
--                                  p_acilis_saati := '08:00', p_kapanis_saati := '20:00',
--                                  p_ucret_1saat := 110, p_ucret_gunluk := 370, p_gecici_kapali := FALSE);
-- -----------------------------------------------------------------------------
-- Parametre listesi değişti: eski (11 parametreli) sürüm silinir, yoksa ikisi yan yana kalırdı.
DROP FUNCTION IF EXISTS api_otopark_guncelle(TEXT, TEXT, INTEGER, TEXT, DOUBLE PRECISION, DOUBLE PRECISION,
                                             INTEGER, INTEGER, TEXT, TEXT, TIMESTAMPTZ);
CREATE OR REPLACE FUNCTION api_otopark_guncelle(
    p_kaynak      TEXT,
    p_dis_id      TEXT,
    p_sehir_id    INTEGER,
    p_ad          TEXT,
    p_enlem       DOUBLE PRECISION,
    p_boylam      DOUBLE PRECISION,
    p_kapasite    INTEGER,
    p_dolu_sayisi INTEGER,
    p_ilce        TEXT DEFAULT NULL,
    p_tur         TEXT DEFAULT NULL,
    p_zaman       TIMESTAMPTZ DEFAULT now(),
    p_adres           TEXT    DEFAULT NULL,
    p_acilis_saati    TEXT    DEFAULT NULL,
    p_kapanis_saati   TEXT    DEFAULT NULL,
    p_hafta_sonu      TEXT    DEFAULT NULL,
    p_ucretsiz_dakika INTEGER DEFAULT NULL,
    p_ucret_1saat     INTEGER DEFAULT NULL,
    p_ucret_2saat     INTEGER DEFAULT NULL,
    p_ucret_4saat     INTEGER DEFAULT NULL,
    p_ucret_gunluk    INTEGER DEFAULT NULL,
    p_abonman_aylik   INTEGER DEFAULT NULL,
    p_tarife_kaynagi  TEXT    DEFAULT NULL,
    p_gecici_kapali   BOOLEAN DEFAULT NULL)
RETURNS INTEGER
SECURITY DEFINER SET search_path = public AS $$
DECLARE
    v_id       INTEGER;
    v_ad       TEXT := COALESCE(NULLIF(btrim(p_ad), ''), 'Otopark ' || p_dis_id);   -- adı boş gelirse
    v_kap_eski INTEGER;
    v_eski     INTEGER;
    v_hedef    INTEGER;
    v_fark     INTEGER;
    v_eklendi  INTEGER;
BEGIN
    IF p_kaynak IS NULL OR p_kaynak = 'simulasyon' THEN
        RAISE EXCEPTION 'Bu fonksiyon sadece API otoparkları içindir (ispark, izmir)';
    END IF;
    IF p_kapasite IS NULL OR p_kapasite <= 0 THEN
        RETURN NULL;                                  -- kapasitesi bilinmeyen otopark atlanır
    END IF;
    v_hedef := LEAST(GREATEST(COALESCE(p_dolu_sayisi, 0), 0), p_kapasite);

    SELECT id, kapasite INTO v_id, v_kap_eski FROM otoparklar WHERE kaynak = p_kaynak AND dis_id = p_dis_id;

    IF v_id IS NULL THEN
        -- Aynı ilde aynı adlı başka otopark varsa adın sonuna API numarası eklenir
        IF EXISTS (SELECT 1 FROM otoparklar WHERE sehir_id = p_sehir_id AND ad = v_ad) THEN
            v_ad := v_ad || ' (' || p_dis_id || ')';
        END IF;
        INSERT INTO otoparklar (id, sehir_id, ad, ilce, enlem, boylam, kapasite, tur,
                                kaynak, dis_id, dolu_sayisi, son_guncelleme)
        SELECT COALESCE(MAX(id), p_sehir_id * 1000) + 1, p_sehir_id, v_ad, p_ilce, p_enlem, p_boylam,
               p_kapasite, p_tur, p_kaynak, p_dis_id, 0, p_zaman
          FROM otoparklar WHERE sehir_id = p_sehir_id
        RETURNING id INTO v_id;
        v_kap_eski := p_kapasite;
    END IF;

    -- Kapasite arttıysa önce kapasite güncellenir (yeni doluluk eski kapasiteyi aşabilir)
    IF p_kapasite >= v_kap_eski THEN
        UPDATE otoparklar SET enlem = p_enlem, boylam = p_boylam, kapasite = p_kapasite,
               ilce = COALESCE(p_ilce, ilce), tur = COALESCE(p_tur, tur)
         WHERE id = v_id;
    END IF;

    -- Doluluk farkı HER ZAMAN araç hareketi olarak yazılır; böylece geçmiş grafiği tutarlı kalır
    SELECT dolu_sayisi INTO v_eski FROM otoparklar WHERE id = v_id;
    v_fark := v_hedef - v_eski;
    INSERT INTO arac_hareketleri (otopark_id, zaman, giris_sayisi, cikis_sayisi)
    VALUES (v_id, p_zaman, GREATEST(v_fark, 0), GREATEST(-v_fark, 0))
    ON CONFLICT (otopark_id, zaman) DO NOTHING;      -- eklenince tetikleyici dolu_sayisi'nı günceller
    GET DIAGNOSTICS v_eklendi = ROW_COUNT;

    IF v_eklendi = 0 THEN
        -- Aynı an için ikinci çağrı: var olan satıra eklenir, doluluk elle yazılır
        UPDATE arac_hareketleri
           SET giris_sayisi = giris_sayisi + GREATEST(v_fark, 0),
               cikis_sayisi = cikis_sayisi + GREATEST(-v_fark, 0)
         WHERE otopark_id = v_id AND zaman = p_zaman;
        UPDATE otoparklar SET dolu_sayisi = v_hedef,
               son_guncelleme = GREATEST(son_guncelleme, p_zaman)
         WHERE id = v_id;
    END IF;

    -- Kapasite düştüyse doluluk indirildikten SONRA kapasite güncellenir
    IF p_kapasite < v_kap_eski THEN
        UPDATE otoparklar SET enlem = p_enlem, boylam = p_boylam, kapasite = p_kapasite,
               ilce = COALESCE(p_ilce, ilce), tur = COALESCE(p_tur, tur)
         WHERE id = v_id;
    END IF;

    -- İsteğe bağlı ek bilgiler: sadece gönderilenler yazılır (NULL = değiştirme)
    UPDATE otoparklar SET
           adres           = COALESCE(NULLIF(btrim(p_adres), ''), adres),
           acilis_saati    = COALESCE(p_acilis_saati, acilis_saati),
           kapanis_saati   = COALESCE(p_kapanis_saati, kapanis_saati),
           hafta_sonu      = COALESCE(p_hafta_sonu, hafta_sonu),
           ucretsiz_dakika = COALESCE(p_ucretsiz_dakika, ucretsiz_dakika),
           ucret_1saat     = COALESCE(p_ucret_1saat, ucret_1saat),
           ucret_2saat     = COALESCE(p_ucret_2saat, ucret_2saat),
           ucret_4saat     = COALESCE(p_ucret_4saat, ucret_4saat),
           ucret_gunluk    = COALESCE(p_ucret_gunluk, ucret_gunluk),
           abonman_aylik   = COALESCE(p_abonman_aylik, abonman_aylik),
           tarife_kaynagi  = COALESCE(p_tarife_kaynagi, tarife_kaynagi),
           gecici_kapali   = COALESCE(p_gecici_kapali, gecici_kapali)
     WHERE id = v_id;

    RETURN v_id;
END;
$$ LANGUAGE plpgsql;

-- -----------------------------------------------------------------------------
-- 13) VERİ KALİTESİ KONTROLÜ
--    SELECT * FROM veri_kontrol();
--    CSV'ler değiştikten (yukle.sql çalıştırıldıktan) sonra olası sorunları listeler.
--    onem: 'hata'  -> düzeltilmeli
--          'uyari' -> bakılmalı, doğru da olabilir (ör. yan yana iki gerçek otopark)
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION veri_kontrol()
RETURNS TABLE (onem TEXT, kontrol TEXT, otopark_id INTEGER, ad TEXT, detay TEXT)
SECURITY DEFINER SET search_path = public, extensions, pg_temp AS $$
    -- Ücretsiz otoparkta "X dk ücretsiz" anlamsız
    SELECT 'hata', 'Ücretsiz otoparkta ücretsiz dakika', o.id, o.ad,
           o.ucretsiz_dakika || ' dk yazıyor, 0 olmalı'
      FROM otoparklar o
     WHERE o.ucret_1saat = 0 AND o.ucret_2saat = 0 AND o.ucret_4saat = 0
       AND o.ucret_gunluk = 0 AND o.ucretsiz_dakika > 0
    UNION ALL
    -- Uzun kalmak kısa kalmaktan ucuz olmamalı
    SELECT 'hata', 'Fiyat sırası bozuk', o.id, o.ad,
           o.ucret_1saat || ' / ' || o.ucret_2saat || ' / ' || o.ucret_4saat || ' / günlük ' || o.ucret_gunluk
      FROM otoparklar o
     WHERE NOT (o.ucret_1saat <= o.ucret_2saat AND o.ucret_2saat <= o.ucret_4saat
                AND o.ucret_4saat <= o.ucret_gunluk)
    UNION ALL
    -- İlçe alanına mahalle adı yazılmış
    SELECT 'hata', 'İlçe alanı hatalı', o.id, o.ad, 'ilçe: ' || o.ilce
      FROM otoparklar o
     WHERE o.ilce ~* '\s(mahallesi|mahalle|mah\.|köyü|belediyesi)$'   -- "Yenimahalle" gibi gerçek ilçeler hariç
    UNION ALL
    -- Tamamı büyük harf isim
    SELECT 'uyari', 'İsim tamamen büyük harf', o.id, o.ad, 'Türkçe yazım kurallarına göre düzeltin'
      FROM otoparklar o
     WHERE o.ad = upper(o.ad)
    UNION ALL
    -- Ek bina / poliklinik / sağlık merkezi için kapasite yüksek
    SELECT 'uyari', 'Ek bina/poliklinik için kapasite yüksek', o.id, o.ad, 'kapasite ' || o.kapasite
      FROM otoparklar o
     WHERE o.ad ~* '(poliklini|ek bina|ek hizmet|semt|sağlık merkezi|ağız ve diş)' AND o.kapasite > 300
    UNION ALL
    -- Aynı ilde, aynı profilde, 300 m içinde iki otopark: tekrar kayıt olabilir (PostGIS)
    SELECT 'uyari', '300 m içinde aynı türde otopark (tekrar olabilir)', a.id, a.ad,
           b.ad || ' (' || b.id || '), ' || ROUND(ST_Distance(a.konum, b.konum)) || ' m'
      FROM otoparklar a
      JOIN otoparklar b ON a.id < b.id AND a.sehir_id = b.sehir_id AND a.profil = b.profil
                       AND ST_DWithin(a.konum, b.konum, 300)
    UNION ALL
    -- Rehber: her ilde en az bir belediye otoparkı (çarşı)
    SELECT 'uyari', 'İlde belediye otoparkı (carsi) yok', NULL, s.ad, 'rehber her ilde en az bir tane istiyor'
      FROM sehirler s
     WHERE s.veri_kaynagi = 'simulasyon'
       AND EXISTS (SELECT 1 FROM otoparklar o WHERE o.sehir_id = s.plaka)
       AND NOT EXISTS (SELECT 1 FROM otoparklar o WHERE o.sehir_id = s.plaka AND o.profil = 'carsi')
    UNION ALL
    -- Simülasyon ili olup hiç otoparkı olmayan il
    SELECT 'hata', 'İlde hiç otopark yok', NULL, s.ad, 'CSV''de bu ilin satırları eksik'
      FROM sehirler s
     WHERE s.veri_kaynagi = 'simulasyon'
       AND NOT EXISTS (SELECT 1 FROM otoparklar o WHERE o.sehir_id = s.plaka)
    UNION ALL
    -- Resmi tatil listesi bitmek üzere (dini bayram tarihleri her yıl eklenmeli)
    SELECT 'uyari', 'Resmi tatil listesi bitmek üzere', NULL, 'resmi_tatiller',
           'son tarih: ' || to_char(MAX(r.tarih), 'DD.MM.YYYY') || ', gelecek yılın tarihlerini ekleyin'
      FROM resmi_tatiller r
    HAVING MAX(r.tarih) < current_date + 60
    UNION ALL
    -- API'den 1 saattir veri gelmeyen otopark
    SELECT 'uyari', 'API verisi eski', o.id, o.ad,
           'son güncelleme: ' || to_char(o.son_guncelleme AT TIME ZONE 'Europe/Istanbul', 'DD.MM.YYYY HH24:MI')
      FROM otoparklar o
     WHERE o.kaynak <> 'simulasyon' AND o.son_guncelleme < now() - INTERVAL '1 hour'
    ORDER BY 1, 2, 4;
$$ LANGUAGE sql STABLE;

-- -----------------------------------------------------------------------------
-- 14) AKILLI ARAMA (pg_trgm)
--    otopark_ara(metin, sehir_id, adet) -> yazım hatasına ve Türkçe karakter eksikliğine dayanıklı arama
--      * Aranan HER kelime eşleşmeli ("trabzon otogar" -> Trabzon'daki otogar, Trabzon'daki her yer değil)
--      * 4+ harfli kelimelerde yazım hatası tolere edilir ("hastne" -> hastanesi)
--      * 2-3 harfli kelimeler sadece kelime başıyla eşleşir ("uni" -> üniversitesi)
--      * Eşanlamlılar: otogar = otobüs terminali, havalimanı = havaalanı
--    Ad + ilçe + il içinde arar; en benzerden sıralar.
--
--    Örnek: SELECT * FROM otopark_ara('kanuni hastne');
--    Örnek: SELECT * FROM otopark_ara('otogar', 61);          -- sadece Trabzon'da
-- -----------------------------------------------------------------------------
-- Türkçe karakterleri sadeleştirir, küçük harfe çevirir, harf/rakam dışını boşluk yapar:
-- "Şehir Hastanesi (AŞTİ)" -> "sehir hastanesi  asti "
CREATE OR REPLACE FUNCTION arama_metni(p_metin TEXT) RETURNS TEXT AS $$
    SELECT regexp_replace(lower(translate(p_metin, 'ÇĞİIÖŞÜÂÎÛçğıöşüâîû', 'CGIIOSUAIUcgiosuaiu')),
                          '[^a-z0-9]+', ' ', 'g');
$$ LANGUAGE sql IMMUTABLE STRICT;

CREATE OR REPLACE FUNCTION otopark_ara(p_metin TEXT, p_sehir_id INTEGER DEFAULT NULL, p_adet INTEGER DEFAULT 10)
RETURNS TABLE (id INTEGER, ad TEXT, ilce TEXT, il TEXT, benzerlik NUMERIC,
               doluluk_durumu TEXT, bos_yer INTEGER, acik_mi BOOLEAN)
SECURITY DEFINER SET search_path = public, extensions, pg_temp AS $$
    WITH sorgu AS (
        SELECT w FROM unnest(string_to_array(btrim(arama_metni(p_metin)), ' ')) w
         WHERE length(w) >= 2
    ),
    belge AS (
        SELECT d.*,
               arama_metni(d.ad || ' ' || COALESCE(d.ilce, '') || ' ' || d.il
                   || CASE WHEN d.ad ~* '(terminal|otogar)'    THEN ' otogar terminal'      ELSE '' END
                   || CASE WHEN d.ad ~* '(havaliman|havaalan)' THEN ' havalimani havaalani' ELSE '' END
               ) AS metin
          FROM otopark_durumu d
         WHERE p_sehir_id IS NULL OR d.sehir_id = p_sehir_id
    ),
    puan AS (
        SELECT b.id,
               -- kelime başında tam eşleşme ("asti" -> AŞTİ, "Araştırma" değil) her zaman 1.0 puan;
               -- 4+ harfte yazım hatalı benzerlik de kabul edilir ama daha düşük puanla
               bool_and(b.metin ~ ('\m' || s.w)
                        OR (length(s.w) >= 4 AND word_similarity(s.w, b.metin) >= 0.5)) AS hepsi,
               AVG(CASE WHEN b.metin ~ ('\m' || s.w) THEN 1.0
                        ELSE word_similarity(s.w, b.metin)::NUMERIC END) AS skor
          FROM belge b CROSS JOIN sorgu s
         GROUP BY b.id
    )
    SELECT b.id, b.ad, b.ilce, b.il, ROUND(p.skor, 2), b.doluluk_durumu, b.bos_yer, b.acik_mi
      FROM puan p JOIN belge b ON b.id = p.id
     WHERE p.hepsi
     ORDER BY p.skor DESC, b.ad
     LIMIT p_adet;
$$ LANGUAGE sql STABLE;

-- -----------------------------------------------------------------------------
-- 15) KULLANICI YETKİLERİ (dosyanın sonunda kalmalı: önceki bütün tablo ve fonksiyonlara izin verir)
--    Herkes 'postgres' yönetici hesabıyla bağlanmasın diye iki yetki grubu:
--      otopark_okuyucu   -> her şeyi OKUR (backend). Hiçbir şeyi değiştiremez.
--      otopark_simulasyon-> okur + SADECE arac_hareketleri'ne yazar (simülasyon).
--                           Doluluk tetikleyiciyle güncellenir; otoparkları değiştiremez.
--    Bunlar giriş yapamayan GRUPLARDIR. Kendi bilgisayarınızda şifreli bir kullanıcı açıp
--    gruba eklersiniz (şifre GitHub'a gitmez):
--      CREATE ROLE backend    LOGIN PASSWORD 'kendi-sifreniz' IN ROLE otopark_okuyucu;
--      CREATE ROLE simulasyon LOGIN PASSWORD 'kendi-sifreniz' IN ROLE otopark_simulasyon;
--    Bağlantı adresi: postgresql://backend:kendi-sifreniz@localhost:5432/otopark
-- -----------------------------------------------------------------------------
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'otopark_okuyucu') THEN
        CREATE ROLE otopark_okuyucu NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'otopark_simulasyon') THEN
        CREATE ROLE otopark_simulasyon NOLOGIN;
    END IF;
END
$$;

DO $$
BEGIN   -- veritabanının adı ne olursa olsun çalışsın
    EXECUTE format('GRANT CONNECT ON DATABASE %I TO otopark_okuyucu, otopark_simulasyon', current_database());
EXCEPTION WHEN insufficient_privilege THEN
    NULL;   -- Supabase: veritabanı herkese zaten açık, bu izin gerekmez
END
$$;
GRANT USAGE ON SCHEMA public TO otopark_okuyucu, otopark_simulasyon;

-- Okuma: bütün tablo ve görünümler, bütün fonksiyonlar
GRANT SELECT ON ALL TABLES IN SCHEMA public TO otopark_okuyucu, otopark_simulasyon;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO otopark_okuyucu, otopark_simulasyon;

-- Yazma: sadece simülasyon, sadece araç hareketleri
GRANT INSERT ON arac_hareketleri TO otopark_simulasyon;

-- Bakım fonksiyonları: sıfırlama sadece yöneticide; özetleme yönetici + simülasyon (bilgi kaybettirmez)
REVOKE EXECUTE ON FUNCTION eski_hareketleri_ozetle(INTEGER) FROM PUBLIC, otopark_okuyucu;
GRANT  EXECUTE ON FUNCTION eski_hareketleri_ozetle(INTEGER) TO otopark_simulasyon;
REVOKE EXECUTE ON FUNCTION simulasyonu_sifirla() FROM PUBLIC, otopark_okuyucu, otopark_simulasyon;

-- API otoparklarını yazan fonksiyon yönetici yetkisiyle çalışır (SECURITY DEFINER);
-- PostgreSQL yeni fonksiyonları varsayılan olarak herkese açtığı için sadece backend'e bırakılır.
REVOKE EXECUTE ON FUNCTION api_otopark_guncelle(TEXT, TEXT, INTEGER, TEXT, DOUBLE PRECISION, DOUBLE PRECISION,
                                                INTEGER, INTEGER, TEXT, TEXT, TIMESTAMPTZ,
                                                TEXT, TEXT, TEXT, TEXT, INTEGER, INTEGER, INTEGER, INTEGER,
                                                INTEGER, INTEGER, TEXT, BOOLEAN)
    FROM PUBLIC, otopark_simulasyon;
GRANT EXECUTE ON FUNCTION api_otopark_guncelle(TEXT, TEXT, INTEGER, TEXT, DOUBLE PRECISION, DOUBLE PRECISION,
                                               INTEGER, INTEGER, TEXT, TEXT, TIMESTAMPTZ,
                                               TEXT, TEXT, TEXT, TEXT, INTEGER, INTEGER, INTEGER, INTEGER,
                                               INTEGER, INTEGER, TEXT, BOOLEAN)
    TO otopark_okuyucu;
REVOKE EXECUTE ON FUNCTION doluluk_guncelle() FROM PUBLIC;

-- Eklenti (PostGIS, pg_trgm) kullanan fonksiyonlar yönetici yetkisiyle çalışır (SECURITY DEFINER):
-- Supabase'de eklentiler 'extensions' şemasındadır ve bizim gruplarımıza kapalıdır. Sadece iki grup çağırabilir.
REVOKE EXECUTE ON FUNCTION otopark_ara(TEXT, INTEGER, INTEGER) FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION veri_kontrol() FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION yakindaki_otoparklar(INTEGER, INTEGER, INTEGER) FROM PUBLIC;

-- Satır düzeyinde güvenlik (RLS): tabloları sadece yukarıdaki iki grup görebilir.
-- Supabase her tabloyu internete açık bir API'ye (anon / authenticated) bağlar; RLS ve aşağıdaki
-- REVOKE'lar bunu kapatır. Yönetici (postgres) ve fonksiyonlar etkilenmez.
DO $$
DECLARE
    t TEXT;
BEGIN
    FOREACH t IN ARRAY ARRAY['bolgeler', 'sehirler', 'otoparklar', 'arac_hareketleri',
                             'arac_hareketleri_saatlik', 'resmi_tatiller'] LOOP
        EXECUTE format('ALTER TABLE %I ENABLE ROW LEVEL SECURITY', t);
        EXECUTE format('DROP POLICY IF EXISTS okuma ON %I', t);
        EXECUTE format('CREATE POLICY okuma ON %I FOR SELECT TO otopark_okuyucu, otopark_simulasyon USING (true)', t);
    END LOOP;
END
$$;
DROP POLICY IF EXISTS simulasyon_yazar ON arac_hareketleri;
CREATE POLICY simulasyon_yazar ON arac_hareketleri FOR INSERT TO otopark_simulasyon WITH CHECK (true);

-- Supabase'in internete açık API rolleri: hiçbir şeye erişemesin (site verisi backend'den gelir)
DO $$
DECLARE
    r TEXT;
BEGIN
    FOREACH r IN ARRAY ARRAY['anon', 'authenticated'] LOOP
        IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = r) THEN
            EXECUTE format('REVOKE ALL ON ALL TABLES    IN SCHEMA public FROM %I', r);
            EXECUTE format('REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM %I', r);
            EXECUTE format('REVOKE ALL ON ALL FUNCTIONS IN SCHEMA public FROM %I', r);
            EXECUTE format('ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON TABLES    FROM %I', r);
            EXECUTE format('ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON SEQUENCES FROM %I', r);
            EXECUTE format('ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON FUNCTIONS FROM %I', r);
        END IF;
    END LOOP;
END
$$;

COMMIT;
