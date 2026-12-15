# Otopark Bilgi Sistemi

Türkiye'nin **81 ilindeki kamu otoparklarının** doluluk, fiyat ve çalışma saatlerini tek haritada gösteren,
mobil uyumlu web sitesi. Bugün otopark doluluğu açık veri olarak sadece İstanbul ve İzmir'de var;
bu proje bunu **her ile** yaymayı hedefliyor.

Programlama 2 dersi grup projesi.

**Proje dosyası** (amaç, kapsam, görev dağılımı, mimari, iş planı): **[PROJE.md](PROJE.md)**

## Hızlı başlangıç

`backend` klasöründe (ilk kurulum için: [backend/README.md](backend/README.md#çalıştırma)):

```
.\venv\Scripts\Activate.ps1
uvicorn main:app --reload
```

- Site: **http://127.0.0.1:8000**
- API dokümanı: http://127.0.0.1:8000/docs
- Backend'in durumu (veritabanı mı CSV mi, canlı veri en son ne zaman çekildi): http://127.0.0.1:8000/api/durum

Veritabanı ekibin ortak **Supabase** projesindedir; kimsenin kendi bilgisayarına PostgreSQL kurması gerekmez.
Bağlantı bilgisi `backend/.env` dosyasına yazılır ([backend/README.md](backend/README.md#veritabanına-bağlamak-bir-kez)).
`.env` yoksa backend CSV dosyalarından okur; site yine çalışır, sadece doluluk boş görünür.

## Sayılarla proje

| | |
|---|---|
| Otopark | **887**, 81 ilin hepsinde |
| Gerçek (canlı) doluluk | **239** otopark: İstanbul İSPARK 233 + İzmir sensörlü 6, **5 dakikada bir** güncellenir |
| Simülasyon doluluğu | 648 otopark (Berk'in simülasyonu bağlanınca) |
| Fiyat tarifesi | **252 gerçek** (İSPARK 232, İzmir 18, diğer iller 2), **634 tahmini** (gerçek tarifelerden türetilmiş, sitede "tahmini" yazar), 1 yok (sadece ticari araç fiyatı olan Gürpınar Balık Hali) |
| Kapsam | Sadece **kamu** otoparkları: belediye otoparkı, devlet hastanesi, devlet üniversitesi, otogar, havalimanı, belediye binası, adliye |

## Ekip

| Kişi     | GitHub         | Görev      | Hazırladığı otopark listeleri                       |
|----------|----------------|------------|-----------------------------------------------------|
| Muratcan | Muratcan16     | Backend    | Marmara, Ege (İzmir dahil)                          |
| İrfan    | Irfan-SAFAK    | Veritabanı | Karadeniz                                           |
| Berk     | BerkEfendioglu | Veritabanı | İç Anadolu, Güneydoğu Anadolu                       |
| Tunç     | TuncKn         | Frontend   | Doğu Anadolu, Akdeniz                               |

## Proje durumu

**Bitenler**

- [x] 7 bölgenin otopark listeleri: gerçek konum ve adres; kapasite, tarife, çalışma saati → [rehber](docs/veri-uretim-rehberi.md)
- [x] PostgreSQL + PostGIS veritabanı (ortak Supabase projesinde): tablolar, görünümler, ücret hesabı, eğilim, tahmin, arama, resmi tatiller → [database](database/README.md)
- [x] Backend veritabanından okuyor (`.env` yoksa CSV'den) → [backend](backend/README.md)
- [x] İSPARK ve İzmir canlı verisi: doluluk, saat, gerçek fiyat, adres, geçici kapalı → [backend](backend/README.md#canlı-veri)
- [x] Site: tam ekran harita, aramalı il seçici, liste, hızlı filtreler, sıralama, favoriler, detay, konum ve uzaklık, TR/EN, açık/koyu tema → [frontend](frontend/README.md)

**Kalanlar**

- [ ] **Berk:** Simülasyon: 648 otoparkın canlı araç giriş/çıkış verisi → [database/README.md](database/README.md#canlı-veri-simülasyon-için)
- [ ] **Herkes:** Supabase davetini kabul edip `backend/.env` dosyasını oluşturmak → [database/README.md](database/README.md#supabase-ortak-veritabanı)

## Veri kaynakları

| Kaynak | Ne için | Durum |
|--------|---------|-------|
| **İSPARK** (İBB açık veri), `api.ibb.gov.tr/ispark/Park` | İstanbul'un 233 otoparkı: anlık doluluk, saat, fiyat, adres | ✅ 5 dakikada bir |
| **İzmir** (İZUM), `openapi.izmir.bel.tr/api/ibb/izum/otoparklar` | İzmir'in sensörlü 6 otoparkı: anlık doluluk, saat | ✅ 5 dakikada bir |
| **İZELMAN** açık verisi (acikveri.bizizmir.com) | İzmir'in diğer 76 otoparkı ve 2026 ücret tablosu | ✅ `ege.csv` |
| **OpenStreetMap** | Diğer illerdeki kamu otoparklarının konumu ve adresi, 81 il sınırı | ✅ CSV'ler |
| **Wikimedia Commons** | Üst kısımdaki Atatürk portresi (1923, kamu malı) | ✅ `frontend/img/ataturk.png` |
| ~~Gaziantep açık veri~~ | Otopark API'si 12–14.12.2026 arası hep hata verdi | ❌ Kullanılmıyor, Gaziantep simülasyonla |
| ~~İzmir: Hatay Pazar Yeri Katlı Otoparkı~~ | Belediye 15.12.2026'da API'de yayınlamayı bıraktı | ❌ API'den alınmıyor, simülasyonla |

Kaynaklar haritanın sağ alt köşesinde yazılıdır (İBB verisi CC BY 4.0, OpenStreetMap ODbL: kaynak göstermek zorunlu).
Doluluğu gerçek olan otoparklar sitede **canlı veri simgesiyle** işaretlidir.

Verinin nasıl hazırlandığı, kurallar ve CSV biçimi: **[docs/veri-uretim-rehberi.md](docs/veri-uretim-rehberi.md)**

## Klasörler ve teknolojiler

| Klasör | İçerik | Teknoloji |
|--------|--------|-----------|
| [`backend/`](backend/README.md) | REST API, İSPARK/İzmir entegrasyonu; siteyi de sunar | Python, FastAPI, psycopg (bağlantı havuzu) |
| [`database/`](database/README.md) | Şema, otopark listeleri (CSV), yükleme dosyası | PostgreSQL 17, PostGIS, Supabase |
| [`frontend/`](frontend/README.md) | Mobil uyumlu site ve **site özellikleri** | HTML, CSS, JavaScript, Leaflet |
| [`docs/`](docs/veri-uretim-rehberi.md) | Veri hazırlama rehberi | — |

## Çalışma kuralları

Herkes doğrudan `main` üzerinde çalışır. Çakışma olmaması için:

1. **İşe başlamadan önce:** `git pull`
2. **Herkes kendi klasöründe çalışır.** Başkasının klasörünü değiştirmeden önce haber ver.
3. **Sık commit, sık push.** Commit mesajı ne yaptığını anlatsın.
4. **Push etmeden önce tekrar:** `git pull`, sonra `git push`
5. Şifre, API anahtarı, Supabase bağlantı adresi gibi bilgiler **`.env` dosyasına** yazılır, GitHub'a gönderilmez
   (şablon: [`backend/.env.example`](backend/.env.example)).
6. Veritabanında tablo ya da sütun adı değişecekse veritabanı ve backend birbirine haber verir.
