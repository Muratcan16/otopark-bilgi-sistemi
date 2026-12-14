# Frontend

Sorumlu: Tunç

HTML + CSS + JavaScript, harita için [Leaflet](https://leafletjs.com/). Kurulum gerektirmez.
Önce telefon için tasarlandı; 960px üstünde masaüstü düzenine (solda liste, sağda harita) geçer.

**Tasarım:** Kurumsal kamu sitesi düzeni — Türk kırmızısı (#E30A17) şerit, beyaz üst kısım, keskin köşeler,
ince kenarlıklar, koyu alt bilgi. Yazı tipleri: başlık **Barlow Semi Condensed**, metin **Source Sans 3** (Google Fonts).
Resmî bir devlet sitesi izlenimi vermemek için "T.C." ibaresi, arma veya kurum logosu **kullanılmaz**.

**Dil:** Sol üstteki bayraklar (🇹🇷 / 🇬🇧) ile Türkçe–İngilizce geçilir; seçim tarayıcıda hatırlanır.
Otopark adları ve adresleri veriden geldiği için çevrilmez. **Favorilerim** sağ üstte.

**Canlı veri simgesi:** Doluluğu belediye API'sinden gelen **her otoparkta** (`kaynak` = `ispark` / `izmir`)
adın yanında yazısız bir **yayın dalgası simgesi** (nokta + titreşen yaylar), haritadaki işaretin köşesinde küçük bir nokta.
Simgenin anlamı renk açıklamasının sonunda ("Belediyeden anlık veri") ve üzerine gelince yazar. "CANLI" yazısı kullanılmaz.

**Tema:** Sağ üstteki **güneş düğmesi** ile Gündüz (açık) / Gece (koyu) tema. Gece moduna geçince ay kayarak güneşin önüne gelir (güneş tutulması), geriye ışık halkası kalır. İlk açılışta cihazın teması kullanılır;
kullanıcı düğmeye basarsa seçimi hatırlanır. Renkler `css/style.css` başındaki `:root` (açık) ve
`:root[data-tema="koyu"]` (koyu) bölümlerindedir. Koyu temada harita görselleri CSS filtresiyle koyulaştırılır.

## Çalıştırma

Site backend tarafından sunulur. `backend` klasöründe:

```
.\venv\Scripts\Activate.ps1
uvicorn main:app --reload
```

- Site: **http://127.0.0.1:8000**
- **Test modu: http://127.0.0.1:8000/?demo** → canlı veri gelene kadar doluluk rastgele üretilir
  (sayfanın üstünde sarı uyarı çıkar). Canlı veri bağlanınca `?demo` olmadan kullanılır.

> Telefondan denemek: `uvicorn main:app --host 0.0.0.0` ile çalıştırıp telefonda `http://BİLGİSAYARIN-IP:8000` aç
> (aynı Wi-Fi). Tarayıcılar konum iznini sadece `https` ya da `localhost` adreslerinde verdiği için
> bu şekilde telefonda **uzaklık özelliği çalışmaz**; diğer her şey çalışır.

## Dosyalar

| Dosya                 | İçerik                                                                 |
|-----------------------|------------------------------------------------------------------------|
| `index.html`          | Sayfa iskeleti (üst kısım, filtreler, liste, harita, detay paneli)     |
| `css/style.css`       | Tasarım. Renkler en üstte `:root` içinde                               |
| `js/dil.js`           | **Türkçe / İngilizce metinler.** Yeni metin eklerken iki dile de ekleyin |
| `js/app.js`           | Tüm mantık: veri çekme, harita, filtre/sıralama, favoriler, detay      |
| `data/iller.geojson`  | 81 ilin sınırları (OpenStreetMap). "Sadece il haritası" için kullanılır |

## Özellikler nerede? (`js/app.js`)

| Özellik                          | Fonksiyon                                   |
|----------------------------------|---------------------------------------------|
| Uzaklık hesabı / gösterimi       | `uzaklikMetre`, `uzaklikYazi`               |
| Renkler (%60 / %90 eşikleri)     | `renk`, `ESIK_SARI`, `ESIK_KIRMIZI`         |
| Konuma git (iPhone → Apple Haritalar) | `yolTarifiLinki`, `cihazIOS`           |
| Sadece il haritası               | `ilHaritasiniGoster`                        |
| Filtreler                        | `filtreDegerleri`, `filtreyeUyar`           |
| Sıralama kuralları               | `SIRALAMALAR`                               |
| Favoriler (tarayıcıda saklanır)  | `favoriDegistir`, `favorileriOku/Yaz`       |
| Detay ekranı                     | `detayAc`                                   |
| Konum izni, bulunduğu ili seçme  | `konumIste`, `noktaIcinde`                  |

Kurallar için ana [README](../README.md#site-özellikleri) dosyasındaki "Site özellikleri" bölümüne bakın.
