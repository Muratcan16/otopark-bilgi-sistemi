/* Sitedeki tüm metinler. Yeni metin eklerken iki dile de eklemeyi unutmayın.
 * Otopark adları ve adresleri veriden geldiği için çevrilmez. */
"use strict";

const METINLER = {
  tr: {
    baslik: "OTOPARK BİLGİ SİSTEMİ", altBaslik: "Türkiye'deki kamu otoparkları",
    ara: "Ara",
    harita: "Harita", liste: "Liste", otoparklar: "Otoparklar", listeBuyut: "Listeyi büyüt / küçült",
    sDolulukKisa: "Doluluk", sFiyatKisa: "Fiyat", listeyeDon: "Listeye dön",
    temizle: "Temizle", sonuclariGoster: "{n} otoparkı göster", ayrintilar: "Ayrıntılar",
    araYer: "Otopark, ilçe ya da adres ara",
    hizliFiltreler: "Hızlı filtreler",
    hYerVar: "Yer var", hAcik: "Açık", hUcretsiz: "Ücretsiz", hYakin: "Yakınımda",
    yakinKonum: "Yakınınızdaki otoparkları görmek için konum izni verin.",
    aramaIcin: "“{q}” araması",
    kartBos: "boş", kartDolu: "dolu", kartKapali: "kapalı", kartVeriYok: "veri yok",
    acikKapanis: "Açık · Kapanış {k}",
    sonGuncelleme: "Son güncelleme · {z}",
    azOnce: "az önce", dkOnce: "{n} dk önce", saatOnce: "{n} saat önce", gunOnce: "{n} gün önce",

    favorilerim: "Favorilerim",
    demoUyari: "Test modu: doluluk değerleri <b>rastgele</b> üretiliyor. Gerçek veri bağlanınca bu uyarı kalkar.",
    il: "İl",
    ilSecin: "Türkiye",
    ilAra: "İl adı ya da plaka", tumIller: "Bütün iller", ilBulunamadi: "Bu adla bir il bulunamadı.",
    veriYok: "veri yok",
    siralama: "Sıralama",
    sUzaklik: "Uzaklık",
    sDoluluk: "Doluluk (boş olan önce)",
    sFiyat: "Fiyat (ucuz olan önce)",
    filtreler: "Filtreler",
    mesafe: "Mesafe",
    tumu: "Tümü",
    km1: "1 km içinde", km5: "5 km içinde", km10: "10 km içinde", km50: "50 km içinde",
    konumYok: "Konum izni verilmediği için kullanılamıyor.",
    doluluk: "Doluluk",
    bos: "Boş", dolmakUzere: "Dolmak üzere", dolu: "Dolu", kapali: "Kapalı",
    fiyat: "Fiyat",
    sadeceUcretsiz: "Sadece ücretsiz",
    maxFiyat: "1 saat en fazla",
    durum: "Durum",
    sadeceAcik: "Sadece şu an açık olanlar",
    otoparkTuru: "Otopark türü",
    yer: "Yer",
    tur_acik: "Açık otopark", tur_kapali: "Kapalı otopark", tur_yol_ustu: "Yol üstü",
    profil_hastane: "Hastane", profil_otogar_havalimani: "Otogar / Havalimanı", profil_universite: "Üniversite",
    profil_is_merkezi: "Belediye / Adliye", profil_carsi: "Çarşı / Merkez", profil_konut: "Konut",
    filtreTemizle: "Filtreleri temizle",
    konumuma: "Konumuma git",
    kapat: "Kapat",
    otoparkBilgisi: "Otopark bilgisi",

    ozetTurkiye: "Türkiye",
    ozetFavori: "Favorilerim",
    otoparkSayisi: "{n} otopark",
    gosterilen: "{n} / {toplam} otopark gösteriliyor", dahaFazla: "+{n} daha göster",
    filtreli: "filtre uygulandı",
    konumGerek: "Uzaklığa göre sıralamak için konum izni gerekiyor.",
    bosFiltre: "Seçilen filtrelere uyan otopark bulunamadı.",
    bosFavori: "Henüz favori otoparkınız yok. Bir otoparkın yanındaki yıldıza dokunarak ekleyebilirsiniz.",
    bosIl: "Bu ilin otopark verisi henüz eklenmedi.",
    bosIlCanli: "Bu ilin otoparkları belediyenin açık veri servisinden canlı olarak gelecek; bağlantı henüz kurulmadı.",
    yuklenemedi: "Veriler yüklenemedi. Sunucunun çalıştığından emin olun.",

    yuzdeDolu: "%{d} dolu",
    bosYer: "{b} boş yer",
    bosYerKisa: "boş yer",
    dolulukBekleniyor: "Doluluk verisi bekleniyor",
    arac: "araç",
    kapasite: "Kapasite",
    acik24: "24 saat açık",
    acikSaat: "Açık · {a}–{k}",
    kapaliHaftaSonu: "Kapalı · Hafta sonu kapalı",
    geciciKapali: "Geçici olarak kapalı",
    kapaliAcilis: "Kapalı · Açılış {a}",
    ucretsiz: "Ücretsiz",
    birSaat: "1 saat {x}",
    fiyatYok: "Fiyat bilgisi yok",
    favoriEkle: "Favorilere ekle",
    favoriCikar: "Favorilerden çıkar",
    favoride: "Favorilerde",
    favoriButon: "Favorilere ekle",
    konumaGit: "Konuma git",
    uzaklik: "Uzaklık",
    calismaSaatleri: "Çalışma saatleri",
    herGun24: "Her gün 24 saat açık",
    herGun: "Her gün", haftaIci: "Hafta içi", haftaSonuKapali: "Hafta sonu kapalı",
    fiyatTarifesi: "Fiyat tarifesi",
    ilkDakika: "İlk {n} dakika",
    saateKadar: "{n} saate kadar",
    gunluk: "Günlük",
    abonman: "Aylık abonman",
    ucretsizOtopark: "Ücretsiz otopark",
    tarifeGercek: "İşletmenin yayınladığı tarife.",
    tarifeTahmini: "Tahmini tarife.",
    tur: "Tür",
    temaKoyu: "Gece", temaAcik: "Gündüz",
    temaKoyuyaGec: "Gece moduna geç (koyu tema)", temaAcigaGec: "Gündüz moduna geç (açık tema)",
    canliAciklama: "Doluluk belediyeden anlık olarak gelen gerçek veridir.",
    bolge_1: "Marmara", bolge_2: "Ege", bolge_3: "Akdeniz", bolge_4: "İç Anadolu",
    bolge_5: "Karadeniz", bolge_6: "Doğu Anadolu", bolge_7: "Güneydoğu Anadolu",
  },

  en: {
    baslik: "CAR PARK INFORMATION SYSTEM", altBaslik: "Public car parks in Türkiye",
    ara: "Search",
    harita: "Map", liste: "List", otoparklar: "Car parks", listeBuyut: "Expand / collapse list",
    sDolulukKisa: "Occupancy", sFiyatKisa: "Price", listeyeDon: "Back to list",
    temizle: "Clear", sonuclariGoster: "Show {n} car parks", ayrintilar: "Details",
    araYer: "Search car park, district or address",
    hizliFiltreler: "Quick filters",
    hYerVar: "Spaces free", hAcik: "Open", hUcretsiz: "Free", hYakin: "Near me",
    yakinKonum: "Allow location access to see car parks near you.",
    aramaIcin: "search “{q}”",
    kartBos: "free", kartDolu: "full", kartKapali: "closed", kartVeriYok: "no data",
    acikKapanis: "Open · Closes {k}",
    sonGuncelleme: "Updated · {z}",
    azOnce: "just now", dkOnce: "{n} min ago", saatOnce: "{n} h ago", gunOnce: "{n} d ago",

    favorilerim: "Favourites",
    demoUyari: "Test mode: occupancy values are generated <b>randomly</b>. This notice disappears once live data is connected.",
    il: "Province",
    ilSecin: "Türkiye",
    ilAra: "Province name or plate code", tumIller: "All provinces", ilBulunamadi: "No province found.",
    veriYok: "no data",
    siralama: "Sort by",
    sUzaklik: "Distance",
    sDoluluk: "Occupancy (emptiest first)",
    sFiyat: "Price (cheapest first)",
    filtreler: "Filters",
    mesafe: "Distance",
    tumu: "All",
    km1: "Within 1 km", km5: "Within 5 km", km10: "Within 10 km", km50: "Within 50 km",
    konumYok: "Unavailable without location permission.",
    doluluk: "Occupancy",
    bos: "Available", dolmakUzere: "Filling up", dolu: "Full", kapali: "Closed",
    fiyat: "Price",
    sadeceUcretsiz: "Free only",
    maxFiyat: "Max. per hour",
    durum: "Status",
    sadeceAcik: "Open now only",
    otoparkTuru: "Car park type",
    yer: "Location type",
    tur_acik: "Open-air", tur_kapali: "Indoor", tur_yol_ustu: "On-street",
    profil_hastane: "Hospital", profil_otogar_havalimani: "Bus station / Airport", profil_universite: "University",
    profil_is_merkezi: "Municipality / Courthouse", profil_carsi: "City centre", profil_konut: "Residential",
    filtreTemizle: "Clear filters",
    konumuma: "Go to my location",
    kapat: "Close",
    otoparkBilgisi: "Car park details",

    ozetTurkiye: "Türkiye",
    ozetFavori: "Favourites",
    otoparkSayisi: "{n} car parks",
    gosterilen: "Showing {n} of {toplam} car parks", dahaFazla: "Show {n} more",
    filtreli: "filters applied",
    konumGerek: "Location permission is needed to sort by distance.",
    bosFiltre: "No car parks match the selected filters.",
    bosFavori: "You have no favourite car parks yet. Tap the star next to a car park to add it.",
    bosIl: "Car park data for this province has not been added yet.",
    bosIlCanli: "Car parks in this province will come live from the municipality's open data service; the connection is not set up yet.",
    yuklenemedi: "Data could not be loaded. Make sure the server is running.",

    yuzdeDolu: "{d}% full",
    bosYer: "{b} spaces free",
    bosYerKisa: "spaces free",
    dolulukBekleniyor: "Awaiting occupancy data",
    arac: "vehicles",
    kapasite: "Capacity",
    acik24: "Open 24 hours",
    acikSaat: "Open · {a}–{k}",
    kapaliHaftaSonu: "Closed · Closed at weekends",
    geciciKapali: "Temporarily closed",
    kapaliAcilis: "Closed · Opens {a}",
    ucretsiz: "Free",
    birSaat: "1 hour {x}",
    fiyatYok: "No price information",
    favoriEkle: "Add to favourites",
    favoriCikar: "Remove from favourites",
    favoride: "Saved",
    favoriButon: "Add to favourites",
    konumaGit: "Directions",
    uzaklik: "Distance",
    calismaSaatleri: "Opening hours",
    herGun24: "Open 24 hours, every day",
    herGun: "Every day", haftaIci: "Weekdays", haftaSonuKapali: "Closed at weekends",
    fiyatTarifesi: "Tariff",
    ilkDakika: "First {n} minutes",
    saateKadar: "Up to {n} hours",
    gunluk: "Daily",
    abonman: "Monthly pass",
    ucretsizOtopark: "Free car park",
    tarifeGercek: "Tariff published by the operator.",
    tarifeTahmini: "Estimated tariff.",
    tur: "Type",
    temaKoyu: "Night", temaAcik: "Day",
    temaKoyuyaGec: "Switch to night mode (dark theme)", temaAcigaGec: "Switch to day mode (light theme)",
    canliAciklama: "Occupancy is real-time data from the municipality.",
    bolge_1: "Marmara Region", bolge_2: "Aegean Region", bolge_3: "Mediterranean Region", bolge_4: "Central Anatolia",
    bolge_5: "Black Sea Region", bolge_6: "Eastern Anatolia", bolge_7: "Southeastern Anatolia",
  },
};

let DIL = (() => {
  try { return localStorage.getItem("otopark-dil") === "en" ? "en" : "tr"; } catch { return "tr"; }
})();

/** Metni seçili dilde döndürür; {n} gibi yer tutucuları doldurur. */
function t(anahtar, degerler = {}) {
  let metin = METINLER[DIL][anahtar] ?? METINLER.tr[anahtar] ?? anahtar;
  for (const [k, v] of Object.entries(degerler)) metin = metin.replaceAll(`{${k}}`, v);
  return metin;
}

/** Sayfadaki sabit metinleri (data-i18n) seçili dile çevirir. */
function sabitMetinleriCevir() {
  document.documentElement.lang = DIL;
  document.title = DIL === "tr" ? "Otopark Bilgi Sistemi" : "Car Park Information System";
  document.querySelectorAll("[data-i18n]").forEach((e) => { e.textContent = t(e.dataset.i18n); });
  document.querySelectorAll("[data-i18n-html]").forEach((e) => { e.innerHTML = t(e.dataset.i18nHtml); });
  document.querySelectorAll("[data-i18n-placeholder]").forEach((e) => { e.placeholder = t(e.dataset.i18nPlaceholder); });
  document.querySelectorAll("[data-i18n-title]").forEach((e) => { e.title = t(e.dataset.i18nTitle); });
  document.querySelectorAll("[data-i18n-aria]").forEach((e) => {
    e.setAttribute("aria-label", t(e.dataset.i18nAria));
    e.title = t(e.dataset.i18nAria);
  });
  // Dil düğmesi öbür dili gösterir: Türkçeyken "EN", İngilizceyken "TR"
  const dd = document.getElementById("dil-dugme");
  if (dd) {
    const obur = DIL === "tr" ? "en" : "tr";
    const ad = obur === "en" ? "Switch to English" : "Türkçeye geç";
    dd.textContent = obur.toUpperCase();
    dd.lang = obur;
    dd.setAttribute("aria-label", ad);
    dd.title = ad;
  }
}
