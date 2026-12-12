/* Sitedeki tüm metinler. Yeni metin eklerken iki dile de eklemeyi unutmayın.
 * Otopark adları ve adresleri veriden geldiği için çevrilmez. */
"use strict";

const METINLER = {
  tr: {
    baslik: "OTOPARK BİLGİ SİSTEMİ",
    favorilerim: "Favorilerim",
    demoUyari: "Test modu: doluluk değerleri <b>rastgele</b> üretiliyor. Gerçek veri bağlanınca bu uyarı kalkar.",
    il: "İl",
    ilSecin: "Türkiye geneli",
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
    altKaynak: "Veri kaynakları: OpenStreetMap katkıcıları (konum, adres), İBB Açık Veri Portalı, İzmir Büyükşehir Belediyesi Açık Veri Portalı, Gaziantep Büyükşehir Belediyesi Açık Veri Platformu.",
    altNot: "Kapasite, fiyat ve çalışma saatlerinin bir kısmı tahminidir. Uzaklıklar kuş uçuşudur. Bu site bir ders projesidir.",

    ozetTurkiye: "Türkiye geneli",
    ozetFavori: "Favorilerim",
    otoparkSayisi: "{n} otopark",
    filtreli: "filtre uygulandı",
    konumGerek: "Uzaklığa göre sıralamak için konum izni gerekiyor.",
    bosFiltre: "Seçilen filtrelere uyan otopark bulunamadı.",
    bosFavori: "Henüz favori otoparkınız yok. Bir otoparkın yanındaki yıldıza dokunarak ekleyebilirsiniz.",
    bosIl: "Bu ilin otopark verisi henüz eklenmedi.",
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
    bolge_1: "Marmara", bolge_2: "Ege", bolge_3: "Akdeniz", bolge_4: "İç Anadolu",
    bolge_5: "Karadeniz", bolge_6: "Doğu Anadolu", bolge_7: "Güneydoğu Anadolu",
  },

  en: {
    baslik: "CAR PARK INFORMATION SYSTEM",
    favorilerim: "Favourites",
    demoUyari: "Test mode: occupancy values are generated <b>randomly</b>. This notice disappears once live data is connected.",
    il: "Province",
    ilSecin: "All of Türkiye",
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
    altKaynak: "Data sources: OpenStreetMap contributors (location, address), Istanbul Metropolitan Municipality Open Data Portal, Izmir Metropolitan Municipality Open Data Portal, Gaziantep Metropolitan Municipality Open Data Platform.",
    altNot: "Some capacity, price and opening hour figures are estimates. Distances are straight-line. This website is a student project.",

    ozetTurkiye: "All of Türkiye",
    ozetFavori: "Favourites",
    otoparkSayisi: "{n} car parks",
    filtreli: "filters applied",
    konumGerek: "Location permission is needed to sort by distance.",
    bosFiltre: "No car parks match the selected filters.",
    bosFavori: "You have no favourite car parks yet. Tap the star next to a car park to add it.",
    bosIl: "Car park data for this province has not been added yet.",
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
  document.querySelectorAll("[data-i18n-aria]").forEach((e) => {
    e.setAttribute("aria-label", t(e.dataset.i18nAria));
    e.title = t(e.dataset.i18nAria);
  });
  document.querySelectorAll(".dil").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.dil === DIL)));
}
