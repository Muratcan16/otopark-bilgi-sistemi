# Frontend

Sorumlu: Tunç

HTML + CSS + JavaScript, harita için [Leaflet](https://leafletjs.com/). Ayrıca kurulum gerektirmez; site backend
tarafından sunulur. Önce telefon için tasarlandı; 960 px üstünde masaüstü düzenine (solda liste, sağda harita) geçer.

## Çalıştırma

`backend` klasöründe `uvicorn main:app --reload` → **http://127.0.0.1:8000** ([backend/README.md](../backend/README.md#çalıştırma))

- **Test modu: http://127.0.0.1:8000/?demo** → doluluğu henüz gelmeyen otoparklarda doluluk rastgele üretilir
  (sayfanın üstünde sarı uyarı çıkar). Ekranları denemek içindir; normal kullanımda `?demo` yazılmaz.
- **Telefondan denemek:** `uvicorn main:app --host 0.0.0.0` ile çalıştırıp telefonda `http://BİLGİSAYARIN-IP:8000`
  açın (aynı Wi-Fi). Tarayıcılar konum iznini sadece `https` ya da `localhost` adreslerinde verdiği için bu şekilde
  **uzaklık özelliği çalışmaz**; diğer her şey çalışır.

## Görünüm

- **Üst kısım:** sol üstte 🇹🇷 / 🇬🇧 bayrakları (dil), ortada **OTOPARK BİLGİ SİSTEMİ**, sağ üstte tema düğmesi ve **Favorilerim**. Logo yok.
- **Tasarım:** kurumsal kamu sitesi düzeni: Türk kırmızısı (#E30A17) şerit, keskin köşeler, ince kenarlıklar, koyu alt bilgi.
  Yazı tipleri: başlık **Barlow Semi Condensed**, metin **Source Sans 3** (Google Fonts).
  Resmî bir devlet sitesi izlenimi vermemek için "T.C." ibaresi, arma veya kurum logosu **kullanılmaz**.
- **Dil:** Türkçe / İngilizce; seçim tarayıcıda hatırlanır. Otopark adları ve adresleri veriden geldiği için çevrilmez.
- **Tema:** güneş düğmesiyle Gündüz (açık) / Gece (koyu). Gece moduna geçerken ay kayarak güneşin önüne gelir
  (güneş tutulması). İlk açılışta cihazın teması kullanılır; düğmeye basılırsa seçim hatırlanır.
  Koyu temada harita görselleri CSS filtresiyle koyulaştırılır.
- **Alt bilgi:** veri kaynakları (OpenStreetMap, İBB, İzmir BB) ve "bazı değerler tahminidir" notu.

## Site özellikleri

### İl haritası

- Bir **il seçilince** sadece o ilin haritası görünür: harita ilin şekline göre kesilir, il dışı sayfa zemin rengindedir,
  harita il dışına kaydırılamaz. 81 ilin sınırı `data/iller.geojson`'da (OpenStreetMap).
- Konum izni verilirse ve henüz il seçilmediyse kullanıcının **bulunduğu il** kendiliğinden seçilir.
- Otoparklar **P işaretleriyle** gösterilir:

  | Renk | Anlamı |
  |------|--------|
  | 🟢 Yeşil | Boş: doluluk %60'ın altında |
  | 🟡 Sarı | Dolmak üzere: %60–%89 |
  | 🔴 Kırmızı | Dolu: %90 ve üstü |
  | ⚪ Gri | Şu an kapalı |
  | Gri-mavi | Doluluk verisi bekleniyor (simülasyon henüz o otopark için veri üretmedi) |

### Canlı veri simgesi

Doluluğu belediye API'sinden gelen **her otoparkta** (İSPARK 233, İzmir 7) adın yanında yazısız bir **yayın dalgası
simgesi** (nokta + titreşen yaylar), haritadaki işaretin köşesinde küçük bir nokta vardır. Anlamı renk açıklamasının
sonunda ("Belediyeden anlık veri") ve simgenin üzerine gelince yazar. "CANLI" yazısı kullanılmaz.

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
**Konuma git** ve **Favorilere ekle**. Telefonda alttan açılır, masaüstünde haritanın sağında.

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
| `index.html` | Sayfa iskeleti (üst kısım, filtreler, liste, harita, detay paneli) |
| `css/style.css` | Tasarım. Açık tema renkleri `:root`, koyu tema `:root[data-tema="koyu"]` içinde |
| `js/dil.js` | **Türkçe / İngilizce metinler.** Yeni metin eklerken iki dile de ekleyin |
| `js/app.js` | Bütün mantık: veri çekme, harita, filtre/sıralama, favoriler, detay, tema |
| `data/iller.geojson` | 81 ilin sınırları (OpenStreetMap) |

### Özellikler kodda nerede? (`js/app.js`)

| Özellik | Fonksiyon |
|---------|-----------|
| Uzaklık hesabı / gösterimi | `uzaklikMetre`, `uzaklikYazi` |
| Renkler (%60 / %90 eşikleri) | `renk`, `ESIK_SARI`, `ESIK_KIRMIZI` |
| Canlı veri simgesi | `canliOtopark`, `canliSimge` |
| Açık/kapalı yazıları | `saatYazi` |
| Konuma git (iPhone → Apple Haritalar) | `yolTarifiLinki`, `cihazIOS` |
| Sadece il haritası | `ilHaritasiniGoster` |
| Filtreler | `filtreDegerleri`, `filtreyeUyar` |
| Sıralama kuralları | `SIRALAMALAR` |
| Favoriler | `favoriDegistir`, `favorileriOku`, `favorileriYaz` |
| Detay ekranı | `detayAc` |
| Konum izni, bulunduğu ili seçme | `konumIste`, `noktaIcinde` |
| Tema, dil | `temaUygula`, `dilDegistir` |
