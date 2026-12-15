# Frontend

Sorumlu: Tunç

HTML + CSS + JavaScript, harita için [Leaflet](https://leafletjs.com/). Ayrıca kurulum gerektirmez; site backend
tarafından sunulur. Önce telefon için tasarlandı. Harita bütün ekranı kaplar; liste telefonda alttan çekilen bir
panelde, 960 px üstünde (masaüstü) haritanın solunda yüzen bir panelde durur.

## Çalıştırma

`backend` klasöründe `uvicorn main:app --reload` → **http://127.0.0.1:8000** ([backend/README.md](../backend/README.md#çalıştırma))

- **Test modu: http://127.0.0.1:8000/?demo** → doluluğu henüz gelmeyen otoparklarda doluluk rastgele üretilir
  (sayfanın üstünde sarı uyarı çıkar). Ekranları denemek içindir; normal kullanımda `?demo` yazılmaz.
- **Telefondan denemek:** `uvicorn main:app --host 0.0.0.0` ile çalıştırıp telefonda `http://BİLGİSAYARIN-IP:8000`
  açın (aynı Wi-Fi). Tarayıcılar konum iznini sadece `https` ya da `localhost` adreslerinde verdiği için bu şekilde
  **uzaklık özelliği çalışmaz**; diğer her şey çalışır.

## Görünüm

- **Üst kısım:** solda kimlik: **Atatürk portresi** ve omzunun arkasından sağa doğru kodla çizilmiş **dalgalanan Türk bayrağı** (TS 2785 ölçüleri, sağa doğru zemine
  karışarak solar; hareket azaltma ayarı açıksa durur), yanında iki satırlı başlık: üstte küçük
  "TÜRKİYE KAMU OTOPARKLARI" (480 px'ten dar telefonda gizli), altında **OTOPARK BİLGİ SİSTEMİ**. "T.C." ve arma yok:
  site resmi bir kurum sitesi izlenimi vermez. Sağda sırayla **Favorilerim**, tema düğmesi ve en sağda dil düğmesi. Logo yok.
- **Arama çubuğu** (haritanın üstünde yüzer): solda **il seçici**, sağda otopark / ilçe / adres araması. Altında hızlı
  filtre düğmeleri: **Yer var**, **Açık**, **Ücretsiz**, **Yakınımda** ve diğer filtreler için **Filtreler**.
- **Telefonda site liste açık başlar.** Altta ortadaki **Harita** düğmesi listeyi indirip haritayı gösterir,
  **Liste** düğmesi listeyi geri açar (detay ya da önizleme kartı açıkken düğme gizlenir).
- **Liste paneli:** telefonda tutamaçtan sürüklenerek üç boyda açılır (küçük / yarım / tam).
- **Liste 20'şer gösterilir:** altta "20 / 887 otopark gösteriliyor" yazısı ve **+20 daha göster** düğmesi vardır
  (son parçada kalan sayı yazar, ör. "+13 daha göster"). Filtre, arama ya da il değişince liste yine 20'den başlar. Haritada bir işarete
  dokununca önce kısa bir **önizleme kartı** çıkar; detay panelin içinde açılır, **Listeye dön** ile geri gelinir.
- **Tasarım:** kurumsal ama özgün: keskin köşeler, ince kenarlıklar; kırmızı vurguyu (#E30A17) üstteki bayrak taşır.
  **Konuma git** düğmesi lacivert (kırmızı "dolu" rengiyle karışmasın diye; koyu temada daha açık mavi).
  Yazı tipleri: başlık **Barlow Semi Condensed**, metin **Source Sans 3** (Google Fonts).
  Resmî bir devlet sitesi izlenimi vermemek için "T.C." ibaresi, arma veya kurum logosu **kullanılmaz**.
- **Dil:** Türkçe / İngilizce, tek düğmeyle: site Türkçeyken düğmede **EN**, İngilizceyken **TR** yazar.
  Seçim tarayıcıda hatırlanır. Otopark adları ve adresleri veriden geldiği için çevrilmez.
- **Tema:** yazısız, tek renk güneş düğmesiyle açık / koyu. Koyu temaya geçerken ay kayarak güneşin önüne gelir
  (güneş tutulması). İlk açılışta cihazın teması kullanılır; düğmeye basılırsa seçim hatırlanır.
  Koyu temada harita görselleri CSS filtresiyle koyulaştırılır.
- **Veri kaynakları** (OpenStreetMap, İBB, İzmir BB) haritanın sağ alt köşesinde yazar. Alt bilgi (footer) yoktur.
- **Renk açıklaması** haritanın sol altında: Boş, Dolmak üzere, Dolu, Kapalı.

## Site özellikleri

### İl seçici

- Arama çubuğunun solundaki düğmeye basınca **aramalı il listesi** açılır (A→Z, her ilin otopark sayısıyla).
- İl **adıyla ya da plakasıyla** aranabilir: `6` ya da `06` → Ankara, `bur` → Bursa. Önce plakası tam tutan,
  sonra adı yazılanla başlayan, en son adında geçen iller gelir. Ok tuşları + Enter ile seçilir, Esc kapatır.
- En üstteki **Türkiye** satırı bütün illeri birlikte gösterir.
- Seçilen il tarayıcıda hatırlanır; site bir dahaki açılışta o ille açılır.

### İl haritası

- **Türkiye** seçiliyken normal dünya haritası görünür, harita Türkiye'ye ortalanır ve serbestçe kaydırılabilir.
- Bir **il seçilince** sadece o ilin haritası görünür: harita ilin şekline göre kesilir, il dışı sayfa zemin rengindedir,
  harita il dışına kaydırılamaz. 81 ilin sınırı `data/iller.geojson`'da (OpenStreetMap).
- Konum izni verilirse ve henüz il seçilmediyse kullanıcının **bulunduğu il** kendiliğinden seçilir.
- Ekranda 300'den fazla otopark varken (Türkiye görünümü) otoparklar **renkli noktalarla** çizilir (canvas):
  887 ayrı işaret kaydırıp yakınlaştırırken haritayı kasıyordu. Yaklaşınca ve il seçilince **P işaretleri** gelir.
- Otoparklar **P işaretleriyle** gösterilir:

  | Renk | Anlamı |
  |------|--------|
  | 🟢 Yeşil | Boş: doluluk %60'ın altında |
  | 🟡 Sarı | Dolmak üzere: %60–%89 |
  | 🔴 Kırmızı | Dolu: %90 ve üstü |
  | ⚪ Gri | Şu an kapalı |
  | Gri-mavi | Doluluk verisi bekleniyor (simülasyon henüz o otopark için veri üretmedi) |

### Canlı veri simgesi

Doluluğu belediye API'sinden gelen **her otoparkta** (İSPARK 233, İzmir 6) yazısız bir **yayın dalgası simgesi**
(nokta + titreşen yaylar) vardır: listede kartın alt satırında açık/kapalı yazısının yanında, detayda adın yanında;
haritadaki işaretin köşesinde de küçük bir nokta. Listede fiyat gösterilmez (detayda var). Anlamı simgenin
üzerine gelince yazar. "CANLI" yazısı kullanılmaz.

### Konum ve uzaklık

- Siteye girince tarayıcı **konum izni** ister. İzin verilmezse site yine çalışır, sadece uzaklık gösterilmez.
- Her otoparkta **kuş uçuşu uzaklık**: 1 km'den az `400 m`, 1–10 km `2,4 km`, 10 km ve üstü `614 km`.
- Uzaklık **tarayıcıda** hesaplanır; kullanıcının konumu sunucuya **gönderilmez** (KVKK).

### Konuma git

| Cihaz | Açılan uygulama | Link |
|-------|-----------------|------|
| iPhone / iPad | **Apple Haritalar** (Google'a gitmez) | `maps://?daddr=ENLEM,BOYLAM&dirflg=d` |
| Android | Google Maps | `https://www.google.com/maps/dir/?api=1&destination=ENLEM,BOYLAM` |
| Bilgisayar | Google Maps (yeni sekme) | aynı Google Maps linki |

Yeni iPad'ler kendini "Mac" olarak tanıtır; dokunmatik ekranlı "Mac" iPad sayılır.

### Sıralama

| Sıralama | Kural |
|----------|-------|
| **Uzaklık** | Yakından uzağa (konum izni yoksa otopark adına göre A→Z) |
| **Doluluk** | En boştan en doluya; eşitse yakın olan önce; kapalılar en sonda |
| **Fiyat** | Ücretsizler en başta, sonra 1 saatlik ücret; eşitse günlük ücret; o da eşitse yakın olan önce |

### Filtreler

Mesafe (1 / 5 / 10 / 50 km), doluluk rengi (boş / dolmak üzere / dolu), sadece ücretsiz, 1 saat en fazla … ₺,
sadece şu an açık olanlar, otopark türü (açık / kapalı / yol üstü), yer türü (hastane, otogar/havalimanı, üniversite,
belediye/adliye, çarşı, konut).

### Favoriler

Her otoparkta yıldız (☆/★) düğmesi; **Favorilerim** (sağ üst) favori otoparkları bütün illerden listeler.
Üyelik olmadığı için favoriler **tarayıcıda** (localStorage) saklanır: aynı cihazda kalıcı, başka cihaza taşınmaz.

### Otopark detayı

Ad (canlıysa simgesiyle), adres, durum, tür, kapasite, uzaklık; **boş yer sayısı** ve doluluk çubuğu;
çalışma saatleri; **fiyat tarifesi** (ücretsiz dakika, 1/2/4 saat, günlük, abonman; gerçek mi tahmini mi);
**Konuma git** ve **Favorilere ekle**. Liste panelinin içinde açılır; **Listeye dön** ile listeye geri dönülür.

### Açık / kapalı yazıları

| Durum | Yazı |
|-------|------|
| 24 saat açık | `24 saat açık` |
| Açık | `Açık · 07:00–23:00` |
| Saat dışında kapalı | `Kapalı · Açılış 08:00` |
| Hafta sonu kapalı otopark, hafta sonu | `Kapalı · Hafta sonu kapalı` |
| API "şu an kapalı" dedi (İSPARK `isOpen = 0`) | `Geçici olarak kapalı` |

Açık/kapalı bilgisi backend'den gelir (`acik_mi`; veritabanı modunda resmi tatilleri de bilir).
Veri 5 dakikada bir, sayfa yenilenmeden tazelenir.

## Dosyalar

| Dosya | İçerik |
|-------|--------|
| `index.html` | Sayfa iskeleti (üst kısım, harita, arama çubuğu, il menüsü, liste paneli, önizleme kartı, filtre penceresi) |
| `css/style.css` | Tasarım. Açık tema renkleri `:root`, koyu tema `:root[data-tema="koyu"]` içinde |
| `js/dil.js` | **Türkçe / İngilizce metinler.** Yeni metin eklerken iki dile de ekleyin |
| `js/app.js` | Bütün mantık: veri çekme, harita, il seçici, panel, filtre/sıralama, favoriler, detay, tema |
| `data/iller.geojson` | 81 ilin sınırları (OpenStreetMap) |
| `img/ataturk.png` | Atatürk portresi, 1923 ([Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Mustafa_Kemal_Atat%C3%BCrk_(white_balance).png), kamu malı); arka planı saydam yapılıp kırpıldı |

### Özellikler kodda nerede? (`js/app.js`)

| Özellik | Fonksiyon |
|---------|-----------|
| Uzaklık hesabı / gösterimi | `uzaklikMetre`, `uzaklikYazi` |
| Renkler (%60 / %90 eşikleri) | `renk`, `ESIK_SARI`, `ESIK_KIRMIZI` |
| Canlı veri simgesi | `canliOtopark`, `canliSimge` |
| Açık/kapalı yazıları | `saatYazi` |
| Konuma git (iPhone → Apple Haritalar) | `yolTarifiLinki`, `cihazIOS` |
| Nokta / P işareti seçimi (`NOKTA_ESIGI`) | `gorunurIsaretleriGuncelle` |
| Sadece il haritası (Türkiye'de dünya haritası) | `ilHaritasiniGoster`, `TURKIYE_SINIRI` |
| Aramalı il seçici | `ilListesiniDoldur`, `ilMenuAc`, `ilSecimOlaylari`, `ilSec` |
| Liste paneli (sürükleme, boylar) | `panelAyarla`, `panelSuruklemeBagla` |
| Hızlı filtreler | `hizliDugmeleriGuncelle` |
| Haritada işarete dokununca kart | `onizlemeGoster`, `isaretSec` |
| Filtreler | `filtreDegerleri`, `filtreyeUyar` |
| Sıralama kuralları | `SIRALAMALAR` |
| Favoriler | `favoriDegistir`, `favorileriOku`, `favorileriYaz` |
| Detay ekranı | `detayAc` |
| Konum izni, bulunduğu ili seçme | `konumIste`, `noktaIcinde` |
| Tema, dil | `temaUygula`, `dilDegistir` |
