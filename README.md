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
backend/    → API, dış API entegrasyonu, canlı simülasyon
frontend/   → Harita ve doluluk ekranları
database/   → Şema (SQL), örnek/seed veriler
docs/       → API sözleşmesi ve notlar
```

## Görev dağılımı

| Kişi       | Görev      | Bölgeler |
|------------|------------|----------|
| Muratcan   | Backend    | (1 bölge) |
| _İsim_     | Veritabanı | (2 bölge) |
| _İsim_     | Veritabanı | (2 bölge) |
| _İsim_     | Frontend   | (2 bölge) |

Bölgeler: Marmara, Ege, Akdeniz, İç Anadolu, Karadeniz, Doğu Anadolu, Güneydoğu Anadolu

## Çalışma kuralları

Herkes doğrudan `main` üzerinde çalışır. Çakışma olmaması için:

1. **İşe başlamadan önce:** `git pull`
2. **Herkes kendi klasöründe çalışır.** Başkasının klasörünü değiştirmeden önce haber ver.
3. **Sık commit, sık push.** Commit mesajı ne yaptığını anlatsın.
4. **Push etmeden önce tekrar:** `git pull`, sonra `git push`
5. Şifre, API anahtarı gibi bilgiler **`.env` dosyasına** yazılır, GitHub'a gönderilmez.
