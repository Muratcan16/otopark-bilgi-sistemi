# Otopark Bilgi Sistemi

Türkiye'deki otoparkların anlık doluluk/boşluk durumunu gösteren sistem.
Şu an bu bilgi açık veri olarak yalnızca İstanbul ve İzmir'de var; bu proje ile **her ilde** olmasını hedefliyoruz.

Programlama 2 dersi grup projesi.

## Veri kaynakları

- **İstanbul (İSPARK, 233 otopark) ve İzmir'in sensörlü 7 otoparkı:** Belediyelerin açık veri API'lerinden, 5 dakikada bir gerçek veri (sitede canlı veri simgesiyle)
- **Diğer iller:** Kamu otoparklarının gerçek konumları + canlı üretilen araç giriş/çıkış verisi

## Teknolojiler

| Katman     | Teknoloji                       |
|------------|---------------------------------|
| Backend    | Python, FastAPI, SQLAlchemy     |
| Veritabanı | PostgreSQL                      |
| Frontend   | HTML, JavaScript, Leaflet       |

## Klasör yapısı

```
backend/    → REST API, dış API entegrasyonu (İstanbul, İzmir)
frontend/   → Harita ve doluluk ekranları
database/   → Şema (SQL), otopark listeleri, canlı araç giriş/çıkış verisi
docs/       → API sözleşmesi ve notlar
```

## Görev dağılımı

| Kişi     | GitHub        | Görev      | Bölgeler                          | İl sayısı |
|----------|---------------|------------|-----------------------------------|-----------|
| Muratcan | Muratcan16    | Backend    | Marmara, Ege                      | 19        |
| İrfan    | Irfan-SAFAK   | Veritabanı | Karadeniz                         | 18        |
| Berk     | BerkEfendioglu | Veritabanı | İç Anadolu, Güneydoğu Anadolu     | 22        |
| Tunç     | TuncKn        | Frontend   | Doğu Anadolu, Akdeniz             | 22        |

Bölgesi olan kişi, o bölgedeki illerin otopark verisini üretmekten sorumludur.
İstanbul ve İzmir'in verisi API'den gelir, üretilmez. Gaziantep diğer iller gibi simülasyonla çalışır.

## Proje durumu

### Bitenler

- [x] Repo, klasör yapısı, çalışma kuralları
- [x] Otopark listeleri: **7 bölgenin hepsi** — 80 il, 647 otopark (İzmir'in 75'i İZELMAN açık verisinden) + **240 canlı API otoparkı** = **887**
- [x] Fiyat tarifeleri ve çalışma saatleri (887 otoparkın hepsi; İSPARK'ın 232'si ve İzmir'in 18'i gerçek tarife)
- [x] Backend iskeleti: otopark listelerini API olarak sunuyor, "şu an açık mı" hesaplıyor → [backend/README.md](backend/README.md)

### Yapılacaklar

- [x] **İrfan:** `database/seed/karadeniz.csv` (18 il)
- [x] **Berk:** `database/seed/ic_anadolu.csv` (13 il), `database/seed/guneydogu.csv` (Gaziantep dahil 9 il)
- [x] **Veritabanı ekibi:** PostgreSQL tabloları ve fonksiyonları → [database/README.md](database/README.md)
- [ ] **Berk:** Canlı araç giriş/çıkış verisi (simülasyon)
- [x] **Backend:** Veritabanından okuma (`.env` yoksa CSV'den) → [backend/README.md](backend/README.md)
- [x] **Backend:** İstanbul (İSPARK) ve İzmir API entegrasyonu, 5 dakikada bir → [backend/README.md](backend/README.md)
- [x] **Muratcan:** `api_otopark_guncelle()` genişletildi: API otoparklarında saat, gerçek fiyat, adres, geçici kapalı → [database/README.md](database/README.md#backend-ile-yapılan-değişiklikler-muratcan)
- [x] **Gaziantep:** Belediyenin otopark API'si bozuk olduğu için API şehirlerinden **çıkarıldı**;
  diğer iller gibi `guneydogu.csv` içinde, doluluğu simülasyondan gelir
- [x] **Frontend:** [Site özellikleri](#site-özellikleri)nin hepsi → [frontend/README.md](frontend/README.md)

### Veriler nasıl?

Hazırlama kuralları, profiller, tarife tablosu ve bölge/il listesi: **[docs/veri-uretim-rehberi.md](docs/veri-uretim-rehberi.md)**
Örnek dosya: [database/seed/ornek.csv](database/seed/ornek.csv)

- **Sadece kamu otoparkları:** devlet hastaneleri, devlet üniversiteleri, otogarlar, havalimanları,
  belediye binaları, adliyeler, belediye otoparkları. AVM, özel hastane vb. **yok**.
- **Konumlar gerçek** (OpenStreetMap). **Kapasiteler tahmini** (otopark türüne göre).
- **Tarifeler:** 1/2/4 saat, günlük ve aylık abonman ücreti. 2 gerçek, 43 ücretsiz, gerisi gerçek
  tarifelerden türetilmiş tahmini fiyat (`tarife_kaynagi` sütunu hangisi olduğunu gösterir).
- **Adres:** Koordinattan bulundu (OpenStreetMap). Mahalle, cadde/sokak, posta kodu, ilçe/il.
- **Çalışma saatleri:** Otopark türüne göre (tahmini). Hastane/otogar/havalimanı 24 saat;
  belediye binası/adliye hafta içi 08:00–18:00; üniversite 07:00–22:00; belediye otoparkı 07:00–23:00.
- **Profil:** Her otoparkın bir profili var (`hastane`, `carsi`, `is_merkezi`, `universite`,
  `otogar_havalimani`, `konut`). Canlı veride araçların ne zaman gelip ne kadar kalacağını profil belirler.

CSV sütunları:

```
plaka, ad, ilce, adres, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika,
ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik,
acilis_saati, kapanis_saati, hafta_sonu, tarife_kaynagi
```

### Canlı veri ve backend bağlantısı

- Her araç girişi/çıkışı `arac_hareketleri` tablosuna yazılır.
- `otoparklar.dolu_sayisi` ve `otoparklar.son_guncelleme` güncellenir — **backend doluluğu bu iki alandan okur.**
- Tablo/sütun adlarını değiştirirseniz backend'e (Muratcan) haber verin.

### Gerçek veri API'leri

| Şehir     | API                                                                 | Durum |
|-----------|---------------------------------------------------------------------|-------|
| İstanbul  | `https://api.ibb.gov.tr/ispark/Park`                                | ✅ 233 otopark, anlık boş yer |
| İzmir     | `https://openapi.izmir.bel.tr/api/ibb/izum/otoparklar`              | ✅ Sensörlü 7 otopark, hepsinde anlık doluluk. İzmir'in diğer 75 kamu otoparkı İZELMAN açık verisinden CSV'ye eklendi |
| ~~Gaziantep~~ | `https://acikveriapi.gaziantep.bel.tr/api/Ulasim/OtoparkDolulukDurumu` | ❌ 12–14.12.2026 arası denendi, belediye tarafında hata. **Kullanılmıyor**, Gaziantep simülasyonla çalışır. |

Veri kaynakları sitenin altında yazıyla belirtilecek (İBB verisi CC BY 4.0 lisanslı, kaynak göstermek zorunlu).

## Site özellikleri

**Siteyi açmak:** `backend` klasöründe `uvicorn main:app --reload` → **http://127.0.0.1:8000**
(canlı veri gelene kadar test için **http://127.0.0.1:8000/?demo**)

Site **mobil uyumlu** (önce telefon için tasarlandı). Logo yok.
Üstte: sol üstte **Türk ve İngiliz bayrağı** (Türkçe / İngilizce dil seçimi), ortada **OTOPARK BİLGİ SİSTEMİ**, sağ üstte **açık/koyu tema düğmesi** ve **Favorilerim**.
Tema ilk açılışta cihazın temasına göre seçilir.
Kurumsal kamu sitesi düzeni (kırmızı-beyaz, sade); "T.C." ibaresi veya arma kullanılmaz.

### 1. Konum ve uzaklık

- Siteye girince tarayıcı **konum izni** ister. İzin verilmezse site yine çalışır, sadece uzaklık gösterilmez.
- Her otoparkın yanında kullanıcıya **kuş uçuşu uzaklık** yazar:

  | Uzaklık        | Gösterim  |
  |----------------|-----------|
  | 1 km'den az    | `400 m`   |
  | 1–10 km        | `2,4 km`  |
  | 10 km ve üstü  | `614 km`  |

- Uzaklık **tarayıcıda** hesaplanır, kullanıcının konumu sunucuya **gönderilmez** (KVKK).

### 2. "Konuma git" butonu

Butona basınca otoparka yol tarifi, cihaza göre doğru harita uygulamasında açılır:

| Cihaz           | Açılan uygulama   | Link                                                          |
|-----------------|-------------------|---------------------------------------------------------------|
| iPhone / iPad   | **Apple Haritalar** (Google'a gitmez) | `maps://?daddr=ENLEM,BOYLAM&dirflg=d`            |
| Android         | Google Maps       | `https://www.google.com/maps/dir/?api=1&destination=ENLEM,BOYLAM` |
| Bilgisayar      | Google Maps (yeni sekme) | aynı Google Maps linki                                 |

> Yeni iPad'ler kendini "Mac" olarak tanıtıyor; dokunmatik ekranlı "Mac" de iPad sayılacak.

### 3. Sıralama

| Sıralama          | Kural                                                                                   |
|-------------------|-----------------------------------------------------------------------------------------|
| **Uzaklık**       | Yakından uzağa. (Konum izni yoksa bu seçenek kapalı.)                                    |
| **Doluluk**       | En boştan en doluya. Doluluğu eşitse → yakın olan önce. Kapalı otoparklar en sonda. |
| **Fiyat**         | 1 saatlik ücret ucuzdan pahalıya (ücretsizler en başta). 1 saatlik ücret eşitse → günlük ücret; o da eşitse → **yakın olan önce**. |

Konum izni yoksa eşitliklerde otopark adına göre (A→Z) sıralanır.

### 4. Filtreler

- **Mesafe:** 1 km, 5 km, 10 km, 50 km içinde / tümü
- **Doluluk:** renge göre — 🟢 boş (%60 altı), 🟡 dolmak üzere (%60–%89), 🔴 dolu (%90+)
- **Fiyat:** sadece ücretsiz / 1 saat ücreti en fazla … TL
- **Şu an açık olanlar**
- **İl / bölge**, **otopark türü** (açık, kapalı, yol üstü), **profil** (hastane, otogar, üniversite…)

### 5. İl haritası

- Kullanıcı bir **il seçince** sitede **sadece o ilin haritası** görünür: harita ilin şekline göre kesilir,
  il dışında komşu iller, deniz vb. **hiçbir şey görünmez** (sayfanın arka planı). Harita il dışına kaydırılamaz.
- O ilin otoparkları haritada **konum işaretleriyle** (pin) gösterilir. İşaretin rengi:

  | Renk       | Anlamı                     |
  |------------|----------------------------|
  | 🟢 Yeşil   | Boş — doluluk **%60'ın altında** |
  | 🟡 Sarı    | Dolmak üzere — doluluk **%60–%89** |
  | 🔴 Kırmızı | Dolu — doluluk **%90 ve üstü**   |
  | ⚪ Gri     | Otopark **şu an kapalı**          |

  Her otoparkın doluluğu her zaman bilinir ("bilinmiyor" durumu yok).
- İşarete tıklayınca otoparkın kısa bilgisi, oradan da detay ekranı açılır.
- İl sınırları için 81 ilin sınır verisi (GeoJSON) kullanılacak (OpenStreetMap kaynaklı).

### 6. Favoriler

- Her otoparkta bir **yıldız (☆/★)** butonu olur; kullanıcı otoparkı favorilerine ekler/çıkarır.
- **"Favorilerim"** bölümünde favori otoparklar doluluk, uzaklık ve açık/kapalı bilgisiyle listelenir.
- Üyelik sistemi olmadığı için favoriler **kullanıcının tarayıcısında** (localStorage) saklanır:
  aynı cihaz ve tarayıcıda kalıcıdır, başka cihaza taşınmaz. Sunucuya kişisel veri gitmez.

### 7. Otopark detay ekranı

Bir otoparka tıklanınca: **ad, adres**, uzaklık, doluluk (dolu/boş/kapasite), açık/kapalı ve çalışma saatleri,
fiyat tarifesi (1/2/4 saat, günlük, abonman, ücretsiz süre), otopark türü, **favori (★)** ve **"Konuma git"** butonu.

### 8. Açık / kapalı ve çalışma saatleri

Backend her otopark için `acik_mi` alanını (Türkiye saatine göre) ve `calisma_saatleri` bilgisini gönderir.
Ekranda şöyle görünür:

- `24 saat açık`
- `Açık · 07:00–23:00`
- `Kapalı · 08:00'de açılır` / `Kapalı · Hafta sonu kapalı`

## Çalışma kuralları

Herkes doğrudan `main` üzerinde çalışır. Çakışma olmaması için:

1. **İşe başlamadan önce:** `git pull`
2. **Herkes kendi klasöründe çalışır.** Başkasının klasörünü değiştirmeden önce haber ver.
3. **Sık commit, sık push.** Commit mesajı ne yaptığını anlatsın.
4. **Push etmeden önce tekrar:** `git pull`, sonra `git push`
5. Şifre, API anahtarı gibi bilgiler **`.env` dosyasına** yazılır, GitHub'a gönderilmez.
