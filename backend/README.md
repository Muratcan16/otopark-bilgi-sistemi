# Backend

Sorumlu: Muratcan

Python + FastAPI. Otopark verisini **PostgreSQL veritabanından** okuyup REST API olarak sunar, siteyi de
ana adresten yayınlar. İstanbul (İSPARK) ve İzmir'in canlı verisini **5 dakikada bir** çekip veritabanına yazar.

## Çalıştırma

İlk kez (`backend` klasöründe):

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

| Adres | Ne |
|-------|----|
| http://127.0.0.1:8000 | Site (backend `frontend` klasörünü de sunar) |
| http://127.0.0.1:8000/docs | API dokümanı: bütün endpoint'ler buradan denenebilir |
| http://127.0.0.1:8000/api/durum | Veritabanı mı CSV mi, kaç otopark, canlı veri en son ne zaman çekildi |

> PowerShell "running scripts is disabled" hatası verirse bir kez: `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`

## Veri kaynağı: veritabanı ya da CSV

| `backend/.env` | Backend ne okur | Doluluk | Açık / kapalı |
|----------------|-----------------|---------|---------------|
| `DATABASE_URL` **var** | PostgreSQL → `otopark_durumu` görünümü | Canlı (API / simülasyon) | Veritabanı hesaplar: resmi tatiller ve geçici kapanma dahil |
| **yok** | `database/seed/*.csv` | Yok (`null`) | Backend hesaplar (tatilleri bilmez) |

Böylece PostgreSQL kurmamış biri de projeyi çalıştırabilir.

### Veritabanına bağlamak (bir kez)

Veritabanı ekibin ortak **Supabase** projesindedir; PostgreSQL kurmak gerekmez.

1. `backend/.env.example` dosyasını kopyalayıp adını **`.env`** yapın.
2. İçindeki `DATABASE_URL` satırına Supabase'in **Session pooler** adresini yazın
   ([database/README.md](../database/README.md#supabase-ortak-veritabanı)). Adres ve şifre ekipten öğrenilir.
3. `.env` GitHub'a gönderilmez; şifre README'ye, koda ya da commit'e **yazılmaz**.

Backend veritabanına bir **bağlantı havuzu** (`psycopg_pool`, en fazla 5 bağlantı) ile bağlanır: her istekte yeni
bağlantı açılmaz, Supabase'in bağlantı sınırı aşılmaz. Sunucu kapanırken havuz da kapatılır.

İsteyen kendi bilgisayarındaki PostgreSQL'e de bağlanabilir
([database/README.md](../database/README.md#kurulum-her-bilgisayarda-bir-kez)); o zaman `DATABASE_URL` yerel adresi gösterir.

> **Türkçe Windows'ta PostgreSQL kurulumu** "locale name Turkish_Türkiye.1254 contains non-ASCII characters"
> hatasıyla veritabanını oluşturamayabilir (programlar kurulur ama hizmet çalışmaz). Çözüm: veritabanını
> Türkçe ayarın ASCII adıyla elle oluşturmak. **Yönetici** PowerShell'de:
> ```
> & "C:\Program Files\PostgreSQL\17\bin\initdb.exe" -D "C:\Program Files\PostgreSQL\17\data" -U postgres -E UTF8 --locale-provider=icu --icu-locale=tr-TR --locale=tr-TR --auth=scram-sha-256 --pwprompt
> & "C:\Program Files\PostgreSQL\17\bin\pg_ctl.exe" register -N postgresql-x64-17 -U "NT AUTHORITY\NetworkService" -D "C:\Program Files\PostgreSQL\17\data" -S auto
> Start-Service postgresql-x64-17
> ```

## Canlı veri

`dis_api.py`, sunucu açılınca hemen ve sonra **5 dakikada bir** arka planda çalışır (sadece veritabanı modunda).

| Kaynak | Adres | Otopark | Gelen bilgi |
|--------|-------|---------|-------------|
| İSPARK | `https://api.ibb.gov.tr/ispark/Park` | 233 | Anlık boş yer, çalışma saati, ücretsiz dakika, geçici kapalı (`isOpen`) |
| İSPARK detay | `https://api.ibb.gov.tr/ispark/ParkDetay?id=…` | 233 | Gerçek tarife ve adres. Otopark başına bir istek (~2 dk) olduğu için **günde bir kez** |
| İzmir (İZUM) | `https://openapi.izmir.bel.tr/api/ibb/izum/otoparklar` | 6 sensörlü | Anlık doluluk, çalışma saati. Ad, ilçe, adres ve tarife İZELMAN açık verisinden (`dis_api.py` içinde) |

- Her otopark veritabanındaki `api_otopark_guncelle()` ile yazılır: yoksa eklenir, varsa güncellenir
  (bkz. [database/README.md](../database/README.md#backend-ile-yapılan-değişiklikler-muratcan)).
- **Hatay Pazar Yeri Katlı Otoparkı** (İzmir) API'den alınmaz (`IZMIR_ATLA`): belediye 15.12.2026'da yayınlamayı
  bıraktı. `ege.csv`'de durur, diğer iller gibi simülasyonla çalışır.
- **Gaziantep**'in otopark API'si sürekli hata verdiği için kullanılmaz; Gaziantep simülasyonla çalışır.
- Bir kaynak hata verirse diğeri etkilenmez. Son çalışmanın sonucu `/api/durum`'da.
- Aralık `.env`'de değiştirilebilir: `DIS_API_DAKIKA=10`. `DIS_API_DAKIKA=0` yazılırsa hiç çekilmez.
- **Sunucu kapalıyken canlı veri güncellenmez**; doluluk en son çekildiği haliyle kalır.

## Endpoint'ler

| Endpoint                    | Açıklama |
|-----------------------------|----------|
| `GET /api/durum`            | Kaynak (`veritabani` / `csv`), otopark ve canlı otopark sayısı, son İSPARK/İzmir güncellemesi |
| `GET /api/bolgeler`         | 7 bölge, il ve otopark sayılarıyla |
| `GET /api/sehirler`         | 81 il (`?bolge_id=1`). `veri_kaynagi`: `api` (İstanbul, İzmir) / `simulasyon` |
| `GET /api/sehirler/{plaka}` | Tek il |
| `GET /api/otoparklar`       | Otoparklar (`?plaka=16`, `?bolge_id=1`, `?profil=hastane`) |
| `GET /api/otoparklar/{id}`  | Tek otopark (id = plaka × 1000 + sıra, ör. `16001`) |

Veritabanı kapalıysa ya da şifre yanlışsa endpoint'ler **503** döner.

**Hız:** yanıtlar gzip ile sıkıştırılır (bütün otoparklar ~590 KB yerine ~50 KB). Bütün otoparkların listesi
20 saniye bellekte tutulur, her istekte Supabase'e gidilmez; canlı veri çekilince bellek hemen yenilenir.

**Site güncellemeleri:** ana sayfa verilirken CSS/JS adreslerine dosyanın değişme zamanı eklenir
(`js/app.js?v=…`). Bir dosya değişince adresi de değişir, tarayıcı eski kopyayı önbellekten kullanamaz.

### Örnek otopark (İSPARK)

```json
{
  "id": 34001,
  "plaka": 34,
  "ad": "15 Temmuz Şehitler Meydanı Zeminaltı Otoparkı",
  "ilce": "Ümraniye",
  "adres": "Ümraniye 15 Temmuz Şehitler Meydanı",
  "enlem": 41.0246,
  "boylam": 29.0915,
  "kapasite": 1029,
  "tur": "kapali",
  "profil": null,
  "ucretsiz_dakika": 15,
  "tarife": {
    "ucret_1saat": 110, "ucret_2saat": 140, "ucret_4saat": 170,
    "ucret_gunluk": 370, "abonman_aylik": 3500,
    "ucretsiz": false, "kaynak": "gercek"
  },
  "calisma_saatleri": {
    "acilis": "00:00", "kapanis": "24:00",
    "hafta_sonu_acik": true, "yirmi_dort_saat": true
  },
  "kaynak": "ispark",
  "acik_mi": true,
  "gecici_kapali": false,
  "dolu_sayisi": 767,
  "doluluk_orani": 74.5,
  "son_guncelleme": "2026-12-14T17:55:00+03:00",
  "egilim": "sabit",
  "net_degisim_30dk": 4
}
```

| Alan | Anlamı |
|------|--------|
| `kaynak` | `ispark` / `izmir` (gerçek, canlı) ya da `simulasyon` |
| `dolu_sayisi`, `doluluk_orani`, `son_guncelleme` | Otoparkın **hiç araç hareketi kaydı yoksa** `null` ("doluluk verisi bekleniyor"). Simülasyon başlamadan veritabanında doluluk 0 görünür; bunu "boş" diye göstermemek için |
| `acik_mi` | Şu an açık mı (Türkiye saati, resmi tatiller, geçici kapanma dahil) |
| `gecici_kapali` | API "şu an kapalı" dedi (İSPARK `isOpen = 0`). Sitede "Geçici olarak kapalı" |
| `egilim` | `doluyor` / `bosaliyor` / `sabit` (son 30 dakika) ya da `null`; `net_degisim_30dk`: aynı sürede araç farkı |
| `tarife` | `null` ise fiyat bilinmiyor; `ucretsiz: true` ise ücretsiz otopark |

## Dosyalar

| Dosya | İçerik |
|-------|--------|
| `main.py` | Endpoint'ler, kaynak seçimi, CSV modunda açık/kapalı hesabı, 5 dakikalık canlı veri döngüsü |
| `dis_api.py` | İSPARK ve İzmir API'lerinden veri çekip veritabanına yazma |
| `veri.py` | İl/bölge listesi; veritabanından (`otopark_durumu`) ya da CSV'den okuma; bağlantı havuzu |
| `.env.example` | `.env` için şifresiz şablon |
| `requirements.txt` | Python paketleri |
