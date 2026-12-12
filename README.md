# Otopark Bilgi Sistemi

Türkiye'deki otoparkların anlık doluluk/boşluk durumunu gösteren sistem.
Şu an bu bilgi yalnızca İstanbul, İzmir ve Gaziantep'te var; bu proje ile **her ilde** olmasını hedefliyoruz.

Programlama 2 dersi grup projesi.

## Veri kaynakları

- **İstanbul, İzmir, Gaziantep:** Belediyelerin açık veri API'lerinden gerçek veri
- **Diğer iller:** Kamu otoparklarının gerçek konumları + canlı üretilen araç giriş/çıkış verisi

## Teknolojiler

| Katman     | Teknoloji                       |
|------------|---------------------------------|
| Backend    | Python, FastAPI, SQLAlchemy     |
| Veritabanı | PostgreSQL                      |
| Frontend   | HTML, JavaScript, Leaflet       |

## Klasör yapısı

```
backend/    → REST API, dış API entegrasyonu (İstanbul, İzmir, Gaziantep)
frontend/   → Harita ve doluluk ekranları
database/   → Şema (SQL), otopark listeleri, canlı araç giriş/çıkış verisi
docs/       → API sözleşmesi ve notlar
```

## Görev dağılımı

| Kişi     | GitHub        | Görev      | Bölgeler                          | İl sayısı |
|----------|---------------|------------|-----------------------------------|-----------|
| Muratcan | Muratcan16    | Backend    | Marmara, Ege                      | 19        |
| İrfan    | Irfan-SAFAK   | Veritabanı | Karadeniz                         | 18        |
| Berk     | _eklenecek_   | Veritabanı | İç Anadolu, Güneydoğu Anadolu     | 22        |
| Tunç     | TuncKn        | Frontend   | Doğu Anadolu, Akdeniz             | 22        |

Bölgesi olan kişi, o bölgedeki illerin otopark verisini üretmekten sorumludur.
İstanbul, İzmir ve Gaziantep'in verisi API'den gelir, üretilmez.

## Proje durumu

### Bitenler

- [x] Repo, klasör yapısı, çalışma kuralları
- [x] Otopark listeleri: **Marmara, Ege, Akdeniz, Doğu Anadolu** — 39 il, 296 otopark
- [x] Fiyat tarifeleri (296 otoparkın hepsi)
- [x] Backend iskeleti: otopark listelerini API olarak sunuyor → [backend/README.md](backend/README.md)

### Yapılacaklar

- [ ] **İrfan:** `database/seed/karadeniz.csv` (18 il)
- [ ] **Berk:** `database/seed/ic_anadolu.csv` (13 il), `database/seed/guneydogu.csv` (Gaziantep hariç 8 il)
- [ ] **Veritabanı ekibi:** PostgreSQL tabloları → taslak [database/README.md](database/README.md)
- [ ] **Veritabanı ekibi:** Canlı araç giriş/çıkış verisi
- [ ] **Backend:** İstanbul, İzmir, Gaziantep API entegrasyonu; CSV yerine veritabanından okuma
- [ ] **Frontend:** Mobil uyumlu Türkiye haritası

### Veriler nasıl?

Hazırlama kuralları, profiller, tarife tablosu ve bölge/il listesi: **[docs/veri-uretim-rehberi.md](docs/veri-uretim-rehberi.md)**
Örnek dosya: [database/seed/ornek.csv](database/seed/ornek.csv)

- **Sadece kamu otoparkları:** devlet hastaneleri, devlet üniversiteleri, otogarlar, havalimanları,
  belediye binaları, adliyeler, belediye otoparkları. AVM, özel hastane vb. **yok**.
- **Konumlar gerçek** (OpenStreetMap). **Kapasiteler tahmini** (otopark türüne göre).
- **Tarifeler:** 1/2/4 saat, günlük ve aylık abonman ücreti. 2 gerçek, 43 ücretsiz, gerisi gerçek
  tarifelerden türetilmiş tahmini fiyat (`tarife_kaynagi` sütunu hangisi olduğunu gösterir).
- **Profil:** Her otoparkın bir profili var (`hastane`, `carsi`, `is_merkezi`, `universite`,
  `otogar_havalimani`, `konut`). Canlı veride araçların ne zaman gelip ne kadar kalacağını profil belirler.

CSV sütunları:

```
plaka, ad, ilce, enlem, boylam, kapasite, tur, profil, ucretsiz_dakika,
ucret_1saat, ucret_2saat, ucret_4saat, ucret_gunluk, abonman_aylik, tarife_kaynagi
```

### Canlı veri ve backend bağlantısı

- Her araç girişi/çıkışı `arac_hareketleri` tablosuna yazılır.
- `otoparklar.dolu_sayisi` ve `otoparklar.son_guncelleme` güncellenir — **backend doluluğu bu iki alandan okur.**
- Tablo/sütun adlarını değiştirirseniz backend'e (Muratcan) haber verin.

## Çalışma kuralları

Herkes doğrudan `main` üzerinde çalışır. Çakışma olmaması için:

1. **İşe başlamadan önce:** `git pull`
2. **Herkes kendi klasöründe çalışır.** Başkasının klasörünü değiştirmeden önce haber ver.
3. **Sık commit, sık push.** Commit mesajı ne yaptığını anlatsın.
4. **Push etmeden önce tekrar:** `git pull`, sonra `git push`
5. Şifre, API anahtarı gibi bilgiler **`.env` dosyasına** yazılır, GitHub'a gönderilmez.
