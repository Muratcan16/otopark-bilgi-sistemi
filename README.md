# Otopark Bilgi Sistemi

Türkiye'deki otoparkların anlık doluluk/boşluk durumunu gösteren sistem.
Şu an bu bilgi yalnızca İstanbul, İzmir ve Gaziantep'te var; bu proje ile **her ilde** olmasını hedefliyoruz.

Programlama 2 dersi grup projesi.

## Veri kaynakları

- **İstanbul, İzmir, Gaziantep:** Belediyelerin açık veri API'lerinden gerçek veri
- **Diğer iller:** Üretilmiş veri + canlı simülasyon (araç giriş/çıkışı sürekli değişir)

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

## Çalışma kuralları

Herkes doğrudan `main` üzerinde çalışır. Çakışma olmaması için:

1. **İşe başlamadan önce:** `git pull`
2. **Herkes kendi klasöründe çalışır.** Başkasının klasörünü değiştirmeden önce haber ver.
3. **Sık commit, sık push.** Commit mesajı ne yaptığını anlatsın.
4. **Push etmeden önce tekrar:** `git pull`, sonra `git push`
5. Şifre, API anahtarı gibi bilgiler **`.env` dosyasına** yazılır, GitHub'a gönderilmez.
