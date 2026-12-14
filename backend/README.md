# Backend

Sorumlu: Muratcan

Python + FastAPI. Otopark verisini **PostgreSQL veritabanından** okuyup frontend'e REST API olarak sunar,
siteyi de ana adresten yayınlar. İstanbul (İSPARK) ve İzmir'in canlı verisini **5 dakikada bir** çekip veritabanına yazar.

## Canlı veri: İSPARK ve İzmir (`dis_api.py`)

| Kaynak | Adres | Otopark |
|--------|-------|---------|
| İSPARK | `https://api.ibb.gov.tr/ispark/Park` | 233 (hepsi anlık boş yer) |
| İzmir (İZUM) | `https://openapi.izmir.bel.tr/api/ibb/izum/otoparklar` | 7 sensörlü otopark |

- Sunucu açılınca hemen, sonra **5 dakikada bir** arka planda çalışır (sadece veritabanı modunda).
  Aralık `.env`'de `DIS_API_DAKIKA=10` gibi değiştirilebilir; `DIS_API_DAKIKA=0` hiç çekmez.
- Her otopark veritabanındaki `api_otopark_guncelle()` ile yazılır (yoksa eklenir, varsa doluluğu güncellenir).
- Bir kaynak hata verirse (ör. İzmir API'si yavaş) diğeri etkilenmez. Son çalışmanın sonucu `/api/durum`'da.
- Doluluğun yanında **çalışma saati, ücretsiz dakika, gerçek tarife, adres ve "geçici kapalı"** bilgisi de yazılır.
  İSPARK'ın tarife ve adresi otopark başına ayrı istekle (`ParkDetay`) alındığı için **günde bir kez** çekilir
  (233 istek, ~2 dakika; sunucu açılışında da çalışır). İzmir'in tarifesi/adresi `dis_api.py`'de (İZELMAN açık verisi).

## Veri kaynağı: veritabanı ya da CSV

| `backend/.env` | Backend ne okur | Doluluk | Açık / kapalı |
|----------------|-----------------|---------|---------------|
| `DATABASE_URL` **var** | PostgreSQL → `otopark_durumu` görünümü | Canlı (simülasyon / API) | Veritabanı hesaplar, **resmi tatilleri bilir** |
| **yok** | `database/seed/*.csv` | Yok (`null`) | Backend hesaplar (tatilleri bilmez) |

Böylece PostgreSQL kurmamış biri de projeyi çalıştırabilir. Hangi kaynağın kullanıldığını
**http://127.0.0.1:8000/api/durum** gösterir.

### Veritabanına bağlamak (bir kez)

1. PostgreSQL + PostGIS kurun, `otopark` veritabanını ve `backend` kullanıcısını açın → [database/README.md](../database/README.md)
2. `backend/.env.example` dosyasını kopyalayıp adını **`.env`** yapın, içine `backend` kullanıcısının şifresini yazın.
   `.env` GitHub'a gönderilmez (`.gitignore`), herkes kendi bilgisayarında kendi şifresiyle oluşturur.

> **Türkçe Windows'ta PostgreSQL kurulumu** "locale name Turkish_Türkiye.1254 contains non-ASCII characters"
> hatasıyla veritabanını oluşturamayabilir (programlar kurulur ama hizmet çalışmaz). Çözüm: veritabanını
> Türkçe ayarın ASCII adıyla elle oluşturmak — yönetici PowerShell'de:
> ```
> & "C:\Program Files\PostgreSQL\17\bin\initdb.exe" -D "C:\Program Files\PostgreSQL\17\data" -U postgres -E UTF8 --locale-provider=icu --icu-locale=tr-TR --locale=tr-TR --auth=scram-sha-256 --pwprompt
> & "C:\Program Files\PostgreSQL\17\bin\pg_ctl.exe" register -N postgresql-x64-17 -U "NT AUTHORITY\NetworkService" -D "C:\Program Files\PostgreSQL\17\data" -S auto
> Start-Service postgresql-x64-17
> ```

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
| `GET /api/durum`                  | Kullanılan kaynak (`veritabani` / `csv`), otopark ve canlı otopark sayısı, son İSPARK/İzmir güncellemesi |
| `GET /api/bolgeler`               | 7 bölge, il ve otopark sayılarıyla                 |
| `GET /api/sehirler`               | 81 il (`?bolge_id=1` ile filtrelenebilir). `veri_kaynagi`: `api` (İstanbul, İzmir) / `simulasyon` |
| `GET /api/sehirler/{plaka}`       | Tek il                                             |
| `GET /api/otoparklar`             | Otoparklar (`?plaka=16`, `?bolge_id=1`, `?profil=hastane`) |
| `GET /api/otoparklar/{id}`        | Tek otopark (id = plaka × 1000 + sıra, ör. `16001`) |

Veritabanı kapalıysa ya da şifre yanlışsa endpoint'ler **503** döner.

### Örnek otopark

```json
{
  "id": 16001,
  "plaka": 16,
  "ad": "Yüksek İhtisas Eğitim ve Araştırma Hastanesi Otoparkı",
  "ilce": "Yıldırım",
  "adres": "Mimar Sinan Mahallesi, Mimar Sinan Bulvarı, 16310 Yıldırım/Bursa",
  "enlem": 40.18489,
  "boylam": 29.12881,
  "kapasite": 430,
  "tur": "acik",
  "profil": "hastane",
  "ucretsiz_dakika": 30,
  "tarife": {
    "ucret_1saat": 30, "ucret_2saat": 40, "ucret_4saat": 50,
    "ucret_gunluk": 70, "abonman_aylik": 800,
    "ucretsiz": false, "kaynak": "tahmini"
  },
  "calisma_saatleri": {
    "acilis": "00:00", "kapanis": "24:00",
    "hafta_sonu_acik": true, "yirmi_dort_saat": true
  },
  "kaynak": "simulasyon",
  "acik_mi": true,
  "dolu_sayisi": null,
  "doluluk_orani": null,
  "son_guncelleme": null,
  "egilim": null,
  "net_degisim_30dk": null
}
```

- `dolu_sayisi`, `doluluk_orani`, `son_guncelleme`: Otoparkın **hiç araç hareketi kaydı yoksa** `null`
  ("doluluk verisi bekleniyor"). Simülasyon başlamadan veritabanında doluluk 0 görünür; bunu "boş" diye
  göstermemek için böyle yapılır.
- `egilim`: `doluyor` / `bosaliyor` / `sabit` (son 30 dakika) ya da `null`. `net_degisim_30dk`: aynı sürede araç farkı.
- `kaynak`: `simulasyon`, `ispark` ya da `izmir`.

## Dosyalar

- `main.py` → endpoint'ler, kaynak seçimi, CSV modunda açık/kapalı hesabı, 5 dakikalık API döngüsü
- `dis_api.py` → İSPARK ve İzmir API'lerinden veri çekip veritabanına yazma
- `veri.py` → il/bölge listesi; veritabanından (`otopark_durumu`) ya da CSV'den okuma
- `.env.example` → `.env` için şablon (şifresiz)
