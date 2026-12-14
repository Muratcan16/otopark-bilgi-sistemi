# Otopark Bilgi Sistemi

Türkiye'nin **81 ilindeki kamu otoparklarının** doluluk, fiyat ve çalışma saatlerini tek haritada gösteren,
mobil uyumlu web sitesi. Bugün otopark doluluğu açık veri olarak sadece İstanbul ve İzmir'de var;
bu proje bunu **her ile** yaymayı hedefliyor.

Programlama 2 dersi grup projesi.

## Hızlı başlangıç

`backend` klasöründe (ilk kurulum için: [backend/README.md](backend/README.md#çalıştırma)):

```
.\venv\Scripts\Activate.ps1
uvicorn main:app --reload
```

- Site: **http://127.0.0.1:8000**
- API dokümanı: http://127.0.0.1:8000/docs
- Backend'in durumu (veritabanı mı CSV mi, canlı veri en son ne zaman çekildi): http://127.0.0.1:8000/api/durum

PostgreSQL kurulu değilse backend CSV dosyalarından okur; site yine çalışır, sadece doluluk boş görünür.

## Sayılarla proje

| | |
|---|---|
| Otopark | **887**, 81 ilin hepsinde |
| Gerçek (canlı) doluluk | **240** otopark: İstanbul İSPARK 233 + İzmir sensörlü 7, **5 dakikada bir** güncellenir |
| Simülasyon doluluğu | 647 otopark (Berk'in simülasyonu bağlanınca) |
| Gerçek fiyat tarifesi | İSPARK 232, İzmir 18, diğer iller 2; kalanlar gerçek tarifelerden türetilmiş tahmin |
| Kapsam | Sadece **kamu** otoparkları: belediye otoparkı, devlet hastanesi, devlet üniversitesi, otogar, havalimanı, belediye binası, adliye |

## Ekip

| Kişi     | GitHub         | Görev      | Hazırladığı otopark listeleri                       |
|----------|----------------|------------|-----------------------------------------------------|
| Muratcan | Muratcan16     | Backend    | Marmara, Ege (İzmir dahil), Akdeniz, Doğu Anadolu   |
| İrfan    | Irfan-SAFAK    | Veritabanı | Karadeniz, İç Anadolu, Güneydoğu Anadolu            |
| Berk     | BerkEfendioglu | Veritabanı | — (simülasyon)                                      |
| Tunç     | TuncKn         | Frontend   | —                                                   |

## Proje durumu

**Bitenler**

- [x] 7 bölgenin otopark listeleri: gerçek konum ve adres; kapasite, tarife, çalışma saati → [rehber](docs/veri-uretim-rehberi.md)
- [x] PostgreSQL + PostGIS veritabanı: tablolar, görünümler, ücret hesabı, eğilim, tahmin, arama, resmi tatiller → [database](database/README.md)
- [x] Backend veritabanından okuyor (`.env` yoksa CSV'den) → [backend](backend/README.md)
- [x] İSPARK ve İzmir canlı verisi: doluluk, saat, gerçek fiyat, adres, geçici kapalı → [backend](backend/README.md#canlı-veri)
- [x] Site: il haritası, liste, filtre, sıralama, favoriler, detay, konum ve uzaklık, TR/EN, açık/koyu tema → [frontend](frontend/README.md)

**Kalanlar**

- [ ] **Berk:** Simülasyon: 647 otoparkın canlı araç giriş/çıkış verisi → [database/README.md](database/README.md#canlı-veri-simülasyon-için)
- [ ] **Herkes:** Kendi bilgisayarına PostgreSQL kurmak → [database/README.md](database/README.md#kurulum-her-bilgisayarda-bir-kez)
  (Türkçe Windows'ta çıkan kurulum hatasının çözümü: [backend/README.md](backend/README.md#veritabanına-bağlamak-bir-kez))

## Veri kaynakları

| Kaynak | Ne için | Durum |
|--------|---------|-------|
| **İSPARK** (İBB açık veri), `api.ibb.gov.tr/ispark/Park` | İstanbul'un 233 otoparkı: anlık doluluk, saat, fiyat, adres | ✅ 5 dakikada bir |
| **İzmir** (İZUM), `openapi.izmir.bel.tr/api/ibb/izum/otoparklar` | İzmir'in sensörlü 7 otoparkı: anlık doluluk, saat | ✅ 5 dakikada bir |
| **İZELMAN** açık verisi (acikveri.bizizmir.com) | İzmir'in diğer 75 otoparkı ve 2026 ücret tablosu | ✅ `ege.csv` |
| **OpenStreetMap** | Diğer illerdeki kamu otoparklarının konumu ve adresi, 81 il sınırı | ✅ CSV'ler |
| ~~Gaziantep açık veri~~ | Otopark API'si 12–14.12.2026 arası hep hata verdi | ❌ Kullanılmıyor, Gaziantep simülasyonla |

Kaynaklar sitenin alt bilgisinde yazılıdır (İBB verisi CC BY 4.0, OpenStreetMap ODbL: kaynak göstermek zorunlu).
Doluluğu gerçek olan otoparklar sitede **canlı veri simgesiyle** işaretlidir.

Verinin nasıl hazırlandığı, kurallar ve CSV biçimi: **[docs/veri-uretim-rehberi.md](docs/veri-uretim-rehberi.md)**

## Klasörler ve teknolojiler

| Klasör | İçerik | Teknoloji |
|--------|--------|-----------|
| [`backend/`](backend/README.md) | REST API, İSPARK/İzmir entegrasyonu; siteyi de sunar | Python, FastAPI, psycopg |
| [`database/`](database/README.md) | Şema, otopark listeleri (CSV), yükleme dosyası | PostgreSQL 17, PostGIS |
| [`frontend/`](frontend/README.md) | Mobil uyumlu site ve **site özellikleri** | HTML, CSS, JavaScript, Leaflet |
| [`docs/`](docs/veri-uretim-rehberi.md) | Veri hazırlama rehberi | — |

## Çalışma kuralları

Herkes doğrudan `main` üzerinde çalışır. Çakışma olmaması için:

1. **İşe başlamadan önce:** `git pull`
2. **Herkes kendi klasöründe çalışır.** Başkasının klasörünü değiştirmeden önce haber ver.
3. **Sık commit, sık push.** Commit mesajı ne yaptığını anlatsın.
4. **Push etmeden önce tekrar:** `git pull`, sonra `git push`
5. Şifre, API anahtarı gibi bilgiler **`.env` dosyasına** yazılır, GitHub'a gönderilmez
   (şablon: [`backend/.env.example`](backend/.env.example)).
6. Veritabanında tablo ya da sütun adı değişecekse veritabanı ve backend birbirine haber verir.
