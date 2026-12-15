# Otopark Bilgi Sistemi: Proje Dosyası

**Ders:** Programlama 2 · **Tür:** Grup projesi · **Repo:** [github.com/Muratcan16/otopark-bilgi-sistemi](https://github.com/Muratcan16/otopark-bilgi-sistemi)

**Ekip:** Muratcan (backend) · İrfan, Berk (veritabanı) · Tunç (frontend)

---

## 1. Amaç

Türkiye'nin **81 ilindeki kamu otoparklarının** doluluk, fiyat ve çalışma saatlerini tek bir haritada gösteren,
telefondan rahatça kullanılabilen bir web sitesi yapmak.

Bir sürücü siteyi açtığında şunları hemen görebilmeli:

- Yakınındaki otoparklar ve **şu an kaç boş yer olduğu**
- Otoparkın **açık olup olmadığı** ve çalışma saatleri
- **Ücret tarifesi** (ilk dakikalar ücretsiz mi, 1 saat, günlük, abonman)
- Otoparka **yol tarifi** (tek dokunuşla Google Haritalar / Apple Haritalar)

## 2. Problem

Otopark doluluğu bugün açık veri olarak sadece **İstanbul (İSPARK)** ve **İzmir**'de yayınlanıyor. Diğer illerde
sürücü, otoparkın dolu olup olmadığını ancak oraya gidince öğreniyor; fiyat ve saat bilgisi de dağınık.
Bu proje, var olan açık veriyi tek yerde toplamayı ve aynı deneyimi **her ile** yaymayı hedefliyor.

## 3. Kapsam

| Dahil | Dahil değil |
|-------|-------------|
| Sadece **kamu** otoparkları: belediye otoparkları (katlı, açık, yol kenarı), devlet hastaneleri, devlet üniversiteleri, otogarlar, havalimanları, belediye binaları, adliyeler | AVM, özel hastane, otel gibi özel işletmeler |
| 81 il, 7 bölge | Rezervasyon ve ödeme |
| Türkçe ve İngilizce | Üyelik (favoriler cihazda saklanır) |
| Telefon, tablet, bilgisayar | Mobil uygulama (site telefonda uygulama gibi çalışır) |

## 4. Ekip ve görev dağılımı

| Kişi | GitHub | Rol | Sorumlulukları | Otopark listesini hazırladığı bölgeler |
|------|--------|-----|----------------|----------------------------------------|
| **Muratcan** | Muratcan16 | Backend | REST API (FastAPI), İSPARK ve İzmir canlı veri entegrasyonu, veritabanı bağlantısı, sunucu | Marmara, Ege |
| **İrfan** | Irfan-SAFAK | Veritabanı | PostgreSQL + PostGIS şeması, görünümler ve fonksiyonlar (ücret hesabı, eğilim, arama, tatiller), veri kalite kontrolü, Supabase kurulumu | Karadeniz |
| **Berk** | BerkEfendioglu | Veritabanı | Kullanıcı yetkileri, doluluk geçmişi ve tahmin, **canlı araç giriş/çıkış simülasyonu** | İç Anadolu, Güneydoğu Anadolu |
| **Tunç** | TuncKn | Frontend | Site tasarımı, harita (Leaflet), liste, filtre ve sıralama, detay ekranı, favoriler, Türkçe/İngilizce, açık/koyu tema | Doğu Anadolu, Akdeniz |

Otopark listeleri (CSV) her bölge için ayrı dosyada; herkes kendi bölgesini ortak bir rehbere göre hazırladı
([docs/veri-uretim-rehberi.md](docs/veri-uretim-rehberi.md)).

## 5. Kullanılan teknolojiler

| Katman | Teknoloji | Neden |
|--------|-----------|-------|
| Veritabanı | **PostgreSQL 17 + PostGIS**, **Supabase** üzerinde | Konum sorguları (yakındaki otoparklar) için PostGIS; ekibin ortak veritabanı için Supabase |
| Backend | **Python 3.13, FastAPI**, psycopg 3 (bağlantı havuzu) | Az kodla hızlı REST API, otomatik API dokümanı (`/docs`) |
| Frontend | **HTML, CSS, JavaScript**, **Leaflet** (harita) | Kurulum gerektirmez, her cihazda çalışır |
| Harita ve konum verisi | **OpenStreetMap** | Ücretsiz ve açık; 81 il sınırı ve otopark konumları |
| Sürüm kontrolü | **Git, GitHub** | Ortak çalışma |

## 6. Mimari

```
   Kullanıcı (telefon / bilgisayar)
            │  http://…:8000
            ▼
   ┌──────────────────────┐        5 dakikada bir       ┌──────────────────────────┐
   │  Backend (FastAPI)   │ ◄────────────────────────── │  İSPARK API (İstanbul)   │
   │  - siteyi sunar      │                             │  İzmir API (İZUM)        │
   │  - REST API /api/... │                             └──────────────────────────┘
   └──────────┬───────────┘
              │  SQL (bağlantı havuzu)
              ▼
   ┌──────────────────────────────────────────┐        ┌──────────────────────────┐
   │  PostgreSQL + PostGIS (Supabase)         │ ◄───── │  Simülasyon (diğer iller) │
   │  otoparklar, araç hareketleri, görünümler │        │  araç giriş / çıkış       │
   └──────────────────────────────────────────┘        └──────────────────────────┘
```

- **Gerçek veri:** İstanbul'un 233 ve İzmir'in 6 sensörlü otoparkı belediye API'lerinden 5 dakikada bir gelir.
- **Simülasyon:** Açık verisi olmayan illerdeki 648 otoparkın doluluğu simülasyonla üretilecek.
- Sitede doluluğu gerçek olan otoparklar **canlı veri simgesiyle** ayrılır.

## 7. Veri kaynakları ve lisanslar

| Kaynak | Ne için | Lisans |
|--------|---------|--------|
| İSPARK (İBB açık veri) | İstanbul: doluluk, saat, fiyat, adres | CC BY 4.0 |
| İzmir Büyükşehir / İZELMAN açık verisi | İzmir: doluluk, otopark listesi, 2026 ücret tablosu | Açık veri |
| OpenStreetMap | Diğer illerdeki otopark konumları ve adresleri, il sınırları, harita | ODbL |
| Wikimedia Commons | Sitedeki Atatürk portresi (1923) | Kamu malı |

Kaynaklar sitede haritanın sağ alt köşesinde yazar (lisans gereği zorunlu).

## 8. Veritabanı tasarımı (özet)

| Tablo / görünüm | İçerik |
|-----------------|--------|
| `bolgeler`, `sehirler` | 7 bölge, 81 il (plaka numarasıyla) |
| `otoparklar` | 887 otopark: konum (PostGIS), kapasite, tür, saatler, tarife, kaynak (`ispark` / `izmir` / `simulasyon`) |
| `arac_hareketleri` | 5 dakikalık araç giriş/çıkış kayıtları (doluluk buradan hesaplanır) |
| `arac_hareketleri_saatlik` | Eski kayıtların saatlik özeti (veritabanı büyümesin diye) |
| `resmi_tatiller` | Açık/kapalı hesabı için |
| `otopark_durumu` (görünüm) | Sitenin okuduğu tek yer: anlık doluluk, açık mı, eğilim |

Otopark numarası `plaka × 1000 + sıra` (ör. Bursa'nın ilk otoparkı `16001`). Ayrıntılar: [database/README.md](database/README.md)

## 9. Sitenin özellikleri

- Tam ekran harita; telefonda alttan çekilen liste, masaüstünde solda liste
- Aramalı il seçici (ad ya da plaka ile), otopark / ilçe / adres araması
- Hızlı filtreler (Yer var, Açık, Ücretsiz, Yakınımda) ve ayrıntılı filtreler
- Doluluk renkleri: boş / dolmak üzere / dolu / kapalı / veri bekleniyor
- Konum izniyle uzaklık (kuş uçuşu; konum sunucuya gönderilmez)
- Otopark detayı: boş yer, çalışma saatleri, fiyat tarifesi, **Konuma git**
- Favoriler, Türkçe / İngilizce, açık / koyu tema

Ayrıntılar: [frontend/README.md](frontend/README.md)

## 10. İş planı

| Aşama | Tarih | Sorumlu | Çıktı |
|-------|-------|---------|-------|
| 1. Planlama | 12.12.2026 | Herkes | Konu, kapsam, görev ve bölge dağılımı, klasör yapısı, veri hazırlama rehberi |
| 2. Otopark listeleri | 12–13.12.2026 | Herkes (kendi bölgesi) | 7 bölgenin CSV dosyaları |
| 3. Veritabanı | 13–14.12.2026 | İrfan, Berk | Şema, yükleme, görünümler, fonksiyonlar, yetkiler, kalite kontrolü |
| 4. Backend | 12–14.12.2026 | Muratcan | REST API, veritabanı bağlantısı, İSPARK ve İzmir canlı verisi |
| 5. Frontend | 12–15.12.2026 | Tunç | Harita, liste, filtreler, detay, favoriler, iki dil, tema, telefon düzeni |
| 6. Ortak veritabanı | 15.12.2026 | İrfan | Supabase'e geçiş, güvenlik ayarları |
| 7. Test ve iyileştirme | 15.12.2026 | Herkes | Hız iyileştirmeleri, veri tutarlılığı, tarife kontrolleri, belgeler |
| 8. Simülasyon | Devam ediyor | Berk | 648 otoparkın araç giriş/çıkış verisi |

## 11. Çalışma düzeni

- Herkes doğrudan `main` dalında çalışır: işe başlamadan `git pull`, bitince `git pull` + `git push`.
- Herkes kendi klasöründe çalışır (`backend/`, `database/`, `frontend/`); başkasının klasörü değişecekse haber verilir.
- Şifre ve bağlantı bilgileri `.env` dosyasında tutulur, GitHub'a gönderilmez.

## 12. Durum

| Bitenler | Kalan |
|----------|-------|
| 887 otopark, 81 il | **Simülasyon:** 648 otoparkın canlı doluluğu |
| Veritabanı (Supabase'de, ortak) | |
| Backend ve canlı veri (İstanbul, İzmir; 5 dakikada bir) | |
| Site (telefon ve masaüstü, iki dil, iki tema) | |

## 13. Sınırlamalar

- **Fiyatlar:** 252 otoparkın tarifesi gerçek (İSPARK, İzmir ücret tablosu ve birkaç kurumun sitesi). Belediyelerin
  çoğu ücretlerini açık veri olarak yayınlamadığı için 634 otoparkta gerçek tarifelerden türetilmiş **tahmini** tarife
  kullanılır; sitede "tahmini" diye yazar.
- **Doluluk:** Gerçek doluluk sadece İstanbul ve İzmir'de var; diğer iller simülasyonla çalışacak.
- **Uzaklık:** Kuş uçuşu hesaplanır; yol ve trafik için "Konuma git" harita uygulamasını açar.

## 14. Çalıştırma

```
cd backend
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn main:app --reload
```

Site: http://127.0.0.1:8000 · API dokümanı: http://127.0.0.1:8000/docs ·
Veritabanı bağlantısı için `backend/.env` gerekir ([backend/README.md](backend/README.md#veritabanına-bağlamak-bir-kez)).
