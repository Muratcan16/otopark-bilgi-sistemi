# Backend

Sorumlu: Muratcan

Python + FastAPI. Dış API entegrasyonu (İSPARK, İzmir, Gaziantep) ve REST API.
Canlı doluluk verisini veritabanından okuyup frontend'e sunar.

## Çalıştırma (ilk kez)

`backend` klasöründe:

```
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn main:app --reload
```

Sonraki seferlerde sadece:

```
.\venv\Scripts\Activate.ps1
uvicorn main:app --reload
```

- Site: **http://127.0.0.1:8000** (backend `frontend` klasörünü de sunar)
- API dokümanı: **http://127.0.0.1:8000/docs** → tüm endpoint'leri buradan deneyebilirsin.

> PowerShell "running scripts is disabled" hatası verirse bir kere şunu çalıştır:
> `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`

## Endpoint'ler

| Endpoint                          | Açıklama                                           |
|-----------------------------------|----------------------------------------------------|
| `GET /api/bolgeler`               | 7 bölge, il ve otopark sayılarıyla                 |
| `GET /api/sehirler`               | 81 il (`?bolge_id=1` ile filtrelenebilir)          |
| `GET /api/sehirler/{plaka}`       | Tek il                                             |
| `GET /api/otoparklar`             | Otoparklar (`?plaka=16`, `?bolge_id=1`, `?profil=hastane`) |
| `GET /api/otoparklar/{id}`        | Tek otopark (id = plaka × 1000 + sıra, ör. `16001`) |

### Örnek otopark

```json
{
  "id": 16001,
  "plaka": 16,
  "ad": "Yüksek İhtisas Eğitim ve Araştırma Hastanesi Otoparkı",
  "ilce": "Yıldırım",
  "adres": "…Mahallesi, … Caddesi, 16… Yıldırım/Bursa",
  "enlem": 40.18489,
  "boylam": 29.12881,
  "kapasite": 430,
  "tur": "acik",
  "profil": "hastane",
  "ucretsiz_dakika": 30,
  "tarife": {
    "ucret_1saat": 35, "ucret_2saat": 45, "ucret_4saat": 60,
    "ucret_gunluk": 90, "abonman_aylik": 1000,
    "ucretsiz": false, "kaynak": "tahmini"
  },
  "calisma_saatleri": {
    "acilis": "00:00", "kapanis": "24:00",
    "hafta_sonu_acik": true, "yirmi_dort_saat": true
  },
  "acik_mi": true,
  "dolu_sayisi": null,
  "doluluk_orani": null,
  "son_guncelleme": null
}
```

`dolu_sayisi`, `doluluk_orani` ve `son_guncelleme` şimdilik `null` — veritabanı ekibinin canlı verisi bağlanınca dolacak.

## Dosyalar

- `main.py` → endpoint'ler
- `veri.py` → bölge/il listesi ve otopark verisinin okunması (şimdilik `database/seed/*.csv`, ileride PostgreSQL)
