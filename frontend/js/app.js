/* Otopark Bilgi Sistemi — frontend
 * Veriyi backend'den (/api) alır; uzaklık, filtre ve sıralama tarayıcıda yapılır.
 * Kullanıcının konumu sunucuya gönderilmez. Metinler js/dil.js içindedir.
 */
"use strict";

// Site backend üzerinden açılırsa aynı adres, dosya olarak açılırsa yerel backend kullanılır.
const API = location.protocol.startsWith("http") ? "" : "http://127.0.0.1:8000";

// ?demo adresiyle açılırsa doluluk rastgele üretilir (canlı veri gelene kadar ekranları test etmek için).
const DEMO = new URLSearchParams(location.search).has("demo");

const ESIK_SARI = 60;     // %60 ve üstü: dolmak üzere
const ESIK_KIRMIZI = 90;  // %90 ve üstü: dolu

const durum = {
  sehirler: [],
  otoparklar: [],
  sinirlar: new Map(),      // plaka -> GeoJSON geometri
  seciliIl: null,           // plaka ya da null (Türkiye geneli)
  favoriGorunumu: false,
  konum: null,              // { enlem, boylam }
  seciliId: null,
  favoriler: new Set(favorileriOku()),
  yerVar: false,            // hızlı filtre: açık ve boş yeri olan
  arama: "",
};

const $ = (s) => document.querySelector(s);
const el = {
  ilDugme: $("#il-dugme"), ilMenu: $("#il-menu"), ilAra: $("#il-ara"), ilListe: $("#il-liste"),
  siralama: $("#siralama"), liste: $("#liste"),
  ozet: $("#liste-ozet"), listeNot: $("#liste-not"),
  filtreAc: $("#filtre-ac"), filtreler: $("#filtreler"), filtreSayisi: $("#filtre-sayisi"),
  fMesafe: $("#f-mesafe"), fMesafeNot: $("#f-mesafe-not"), fUcretsiz: $("#f-ucretsiz"),
  fMaxFiyat: $("#f-max-fiyat"), fAcik: $("#f-acik"), fTur: $("#f-tur"), fProfil: $("#f-profil"),
  detay: $("#detay"), detayIcerik: $("#detay-icerik"), perde: $("#perde"),
  sahne: $(".sahne"), panel: $("#panel"), listeGorunumu: $("#liste-gorunumu"), ustArac: $("#ust-arac"),
  onizleme: $("#onizleme"),
  favoriDugme: $("#favori-dugme"), favoriSayisi: $("#favori-sayisi"), konumum: $("#konumum"),
};

const YILDIZ_SVG = '<svg viewBox="0 0 24 24" width="20" height="20" aria-hidden="true"><path d="M12 2.8l2.8 5.9 6.4.8-4.7 4.4 1.2 6.4L12 17.2l-5.7 3.1 1.2-6.4L2.8 9.5l6.4-.8z" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/></svg>';

/* ================= Yardımcılar ================= */

function kacis(metin) {
  return String(metin ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
}

const yerel = () => (DIL === "tr" ? "tr-TR" : "en-GB");
const sayi = (n) => new Intl.NumberFormat(yerel()).format(n);
const ondalik = (n) => new Intl.NumberFormat(yerel(), { minimumFractionDigits: 1, maximumFractionDigits: 1 }).format(n);
const tl = (n) => `${sayi(n)} ₺`;

/** Kuş uçuşu uzaklık (metre) — Haversine formülü */
function uzaklikMetre(a, b) {
  const R = 6371000, rad = Math.PI / 180;
  const dEnlem = (b.enlem - a.enlem) * rad, dBoylam = (b.boylam - a.boylam) * rad;
  const h = Math.sin(dEnlem / 2) ** 2 + Math.cos(a.enlem * rad) * Math.cos(b.enlem * rad) * Math.sin(dBoylam / 2) ** 2;
  return 2 * R * Math.asin(Math.sqrt(h));
}

/** 400 m · 2,4 km · 614 km */
function uzaklikYazi(m) {
  const metre = Math.max(10, Math.round(m / 10) * 10);
  if (metre < 1000) return `${metre} m`;
  const km = Math.round(m / 100) / 10;   // önce yuvarla, sonra karar ver (9.999 m → 10 km, "10,0 km" değil)
  if (km < 10) return `${ondalik(km)} km`;
  return `${sayi(Math.round(m / 1000))} km`;
}

/** Otoparkın renk sınıfı: yesil / sari / kirmizi / gri (kapalı) / bekliyor (doluluk henüz yok) */
function renk(o) {
  if (!o.acik_mi) return "gri";
  if (o.doluluk_orani == null) return "bekliyor";
  if (o.doluluk_orani >= ESIK_KIRMIZI) return "kirmizi";
  if (o.doluluk_orani >= ESIK_SARI) return "sari";
  return "yesil";
}
const RENK_KODU = { yesil: "#1b7f46", sari: "#d49a00", kirmizi: "#c62828", gri: "#8c8c88", bekliyor: "#4a5a70" };
const renkAdi = (r) => ({ yesil: t("bos"), sari: t("dolmakUzere"), kirmizi: t("dolu"), gri: t("kapali"), bekliyor: t("dolulukBekleniyor") }[r]);

function saatYazi(o) {
  const s = o.calisma_saatleri;
  if (o.gecici_kapali) return t("geciciKapali");
  if (o.acik_mi) return s.yirmi_dort_saat ? t("acik24") : t("acikSaat", { a: s.acilis, k: s.kapanis });
  const gun = new Date().getDay(); // 0 pazar, 6 cumartesi
  if ((gun === 0 || gun === 6) && !s.hafta_sonu_acik) return t("kapaliHaftaSonu");
  return t("kapaliAcilis", { a: s.acilis });
}

/** Kartta kısa saat yazısı: "24 saat açık" / "Açık · Kapanış 22:00" / "Kapalı · Açılış 08:00" */
function saatKisa(o) {
  const s = o.calisma_saatleri;
  if (o.acik_mi && !s.yirmi_dort_saat) return t("acikKapanis", { k: s.kapanis });
  return saatYazi(o);
}

/** "3 dk önce" gibi */
function goreliZaman(iso) {
  const dk = Math.max(0, Math.round((Date.now() - new Date(iso).getTime()) / 60000));
  if (dk < 1) return t("azOnce");
  if (dk < 60) return t("dkOnce", { n: dk });
  if (dk < 48 * 60) return t("saatOnce", { n: Math.round(dk / 60) });
  return t("gunOnce", { n: Math.round(dk / 1440) });
}

/** Arama için: küçük harf, Türkçe karakterler sadeleşir ("Şehir" -> "sehir", "İzmir" -> "izmir") */
function aramaMetni(m) {
  return String(m ?? "").toLocaleLowerCase("tr-TR")
    .replace(/ç/g, "c").replace(/ğ/g, "g").replace(/ı/g, "i").replace(/ö/g, "o").replace(/ş/g, "s").replace(/ü/g, "u")
    .replace(/[^a-z0-9 ]+/g, " ");
}

function fiyatYazi(o) {
  if (!o.tarife) return t("fiyatYok");
  if (o.tarife.ucretsiz) return t("ucretsiz");
  return t("birSaat", { x: tl(o.tarife.ucret_1saat) });
}

function cihazIOS() {
  const ua = navigator.userAgent;
  // Yeni iPad'ler kendini Mac olarak tanıtıyor: dokunmatik "Mac" = iPad
  return /iPad|iPhone|iPod/.test(ua) || (/Macintosh/.test(ua) && navigator.maxTouchPoints > 1);
}

/** iPhone/iPad'de Apple Haritalar, diğerlerinde Google Maps */
function yolTarifiLinki(o) {
  const hedef = `${o.enlem},${o.boylam}`;
  if (cihazIOS()) return `maps://?daddr=${hedef}&dirflg=d`;
  return `https://www.google.com/maps/dir/?api=1&destination=${hedef}`;
}

function favorileriOku() {
  try { return JSON.parse(localStorage.getItem("otopark-favoriler") || "[]"); } catch { return []; }
}
function favorileriYaz() {
  try { localStorage.setItem("otopark-favoriler", JSON.stringify([...durum.favoriler])); } catch { /* gizli sekme vb. */ }
}

/** Nokta, GeoJSON (Multi)Polygon'un içinde mi? (ışın atma yöntemi) */
function noktaIcinde(boylam, enlem, geometri) {
  const poligonlar = geometri.type === "Polygon" ? [geometri.coordinates] : geometri.coordinates;
  const halkadaMi = (halka) => {
    let icinde = false;
    for (let i = 0, j = halka.length - 1; i < halka.length; j = i++) {
      const [xi, yi] = halka[i], [xj, yj] = halka[j];
      if ((yi > enlem) !== (yj > enlem) && boylam < ((xj - xi) * (enlem - yi)) / (yj - yi) + xi) icinde = !icinde;
    }
    return icinde;
  };
  return poligonlar.some((p) => halkadaMi(p[0]) && !p.slice(1).some(halkadaMi));
}

const ilAdiBul = (plaka) => durum.sehirler.find((s) => s.plaka === plaka)?.ad ?? "";

/** Doluluğu belediye API'sinden gelen otoparklar (İSPARK, İzmir) */
const canliOtopark = (o) => o.kaynak && o.kaynak !== "simulasyon";
const ilApiMi = (plaka) => durum.sehirler.find((s) => s.plaka === plaka)?.veri_kaynagi === "api";
/** Yazısız canlı veri simgesi: nokta + iki yanında titreşen yayın dalgaları */
const canliSimge = () => `<span class="canli-simge" role="img" aria-label="${kacis(t("canliAciklama"))}" title="${kacis(t("canliAciklama"))}">
  <svg viewBox="0 0 24 16" width="20" height="14" aria-hidden="true"><circle cx="12" cy="8" r="2.6" fill="currentColor"/>
  <path class="dalga d1" d="M7.8 3.8a6 6 0 0 0 0 8.4M16.2 3.8a6 6 0 0 1 0 8.4"/>
  <path class="dalga d2" d="M4.6 1.2a9.6 9.6 0 0 0 0 13.6M19.4 1.2a9.6 9.6 0 0 1 0 13.6"/></svg></span>`;

/* ================= Demo doluluk (sadece ?demo ile) ================= */

function demoDoluluk(o) {
  // Otoparka ve 10 dakikalık zaman dilimine göre sabit, sayfa yenilenince değişmeyen rastgele değer
  const x = (o.id * 9301 + Math.floor(Date.now() / 600000) * 49297) % 233280;
  const oran = Math.round((x / 233280) * 100);
  o.dolu_sayisi = Math.round((o.kapasite * oran) / 100);
  o.doluluk_orani = oran;
}

/* ================= Panel ve yüzen öğeler ================= */

const masaustu = () => matchMedia("(min-width: 960px)").matches;
let panelDurumu = "tam";            // telefonda: kucuk / yarim / tam (site liste açık başlar)

/** Panelin her konumda ekranda görünen yüksekliği (px) */
function panelYukseklikleri() {
  const sahneH = el.sahne.clientHeight;
  const tam = el.panel.offsetHeight;
  const kucuk = Math.min(tam, $("#tutamac").offsetHeight + $(".liste-baslik").offsetHeight + 2);
  return { kucuk, yarim: Math.min(tam, Math.max(kucuk, Math.round(sahneH * 0.45))), tam };
}

/** Panelin görünen yüksekliğini uygular; harita düğmeleri ve önizleme kartı onun üstünde durur */
function panelYuksekligiUygula(px) {
  el.sahne.style.setProperty("--panel-gorunen", `${px}px`);
  el.sahne.style.setProperty("--panel-gorunen-px", `${px}px`);
}

function panelAyarla(yeni) {
  if (masaustu()) { el.sahne.style.removeProperty("--panel-gorunen-px"); el.sahne.dataset.panel = ""; return; }
  panelDurumu = yeni;
  el.panel.dataset.durum = yeni;
  el.sahne.dataset.panel = yeni;
  panelYuksekligiUygula(panelYukseklikleri()[yeni]);
}

/** Üstteki arama kutusunun alt kenarı: panel ve harita bunun altından başlar */
function ustAracOlc() {
  el.sahne.style.setProperty("--ust-arac-alt", `${el.ustArac.offsetTop + el.ustArac.offsetHeight}px`);
}

/** Haritayı sığdırırken yüzen paneller için bırakılacak boşluk */
function haritaBosluklari() {
  const ust = el.ustArac.offsetTop + el.ustArac.offsetHeight;
  if (masaustu()) return { solUst: L.point(16 + el.panel.offsetWidth + 16, 16), sagAlt: L.point(16, 16) };
  // Liste tam açıkken harita arkada kalır: "Harita"ya basınca doğru görünsün diye küçük panele göre sığdırılır
  const y = panelYukseklikleri();
  return { solUst: L.point(12, ust + 8), sagAlt: L.point(12, (panelDurumu === "tam" ? y.kucuk : y[panelDurumu]) + 8) };
}

/** Telefonda paneli parmakla sürükleme; kısa dokunuş bir sonraki konuma geçirir */
function panelSuruklemeBagla() {
  let basY = null, basGorunen = 0, oynadi = false;
  const tutulacaklar = [$("#tutamac"), $(".liste-baslik")];
  const bitir = () => {
    if (basY == null) return;
    el.panel.classList.remove("surukleniyor");
    const y = panelYukseklikleri();
    const simdiki = parseFloat(getComputedStyle(el.sahne).getPropertyValue("--panel-gorunen")) || y[panelDurumu];
    if (!oynadi) panelAyarla(panelDurumu === "kucuk" ? "yarim" : panelDurumu === "yarim" ? "tam" : "yarim");
    else panelAyarla(Object.entries(y).sort((a, b) => Math.abs(a[1] - simdiki) - Math.abs(b[1] - simdiki))[0][0]);
    basY = null;
  };
  for (const t of tutulacaklar) {
    t.addEventListener("pointerdown", (e) => {
      if (masaustu() || e.target.closest("select, button, input, a")) return;
      basY = e.clientY; basGorunen = panelYukseklikleri()[panelDurumu]; oynadi = false;
      el.panel.classList.add("surukleniyor");
      t.setPointerCapture(e.pointerId);
    });
    t.addEventListener("pointermove", (e) => {
      if (basY == null) return;
      const fark = basY - e.clientY;
      if (Math.abs(fark) > 6) oynadi = true;
      const y = panelYukseklikleri();
      panelYuksekligiUygula(Math.max(y.kucuk, Math.min(y.tam, basGorunen + fark)));
    });
    t.addEventListener("pointerup", bitir);
    t.addEventListener("pointercancel", bitir);
  }
  $("#tutamac").addEventListener("keydown", (e) => {
    if (e.key === "Enter" || e.key === " ") { e.preventDefault(); panelAyarla(panelDurumu === "tam" ? "yarim" : "tam"); }
  });
}

/* ================= Harita ================= */

const harita = L.map("harita", { zoomControl: false, attributionControl: true, zoomSnap: 0.25 });
L.control.zoom({ position: "bottomright" }).addTo(harita);
L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {
  maxZoom: 19,
  // Veri kaynakları (lisans gereği): OpenStreetMap (ODbL), İBB açık veri (CC BY 4.0), İzmir BB açık veri
  attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> · '
    + '<a href="https://data.ibb.gov.tr">İBB</a> · <a href="https://acikveri.bizizmir.com">İzmir BB</a>',
}).addTo(harita);
harita.attributionControl.setPrefix(false);
harita.createPane("maske").style.zIndex = 350;   // karolar (200) ile işaretler (600) arası
const maskeCizici = L.svg({ pane: "maske", padding: 1.5 });
harita.setView([39.0, 35.2], 5.5);

const katmanlar = { isaretler: L.layerGroup().addTo(harita), noktalar: L.layerGroup().addTo(harita), maske: null, sinir: null, ben: null };
const isaretler = new Map(); // otopark id -> L.marker (P işareti)
const noktalar = new Map();  // otopark id -> L.circleMarker (uzaktan bakınca renkli nokta)
const noktaCizici = L.canvas({ padding: 0.3 });

function pinIkonu(o, secili) {
  const r = RENK_KODU[renk(o)];
  const svg = `<svg width="28" height="38" viewBox="0 0 28 38" aria-hidden="true">
    <path d="M14 1C6.8 1 1 6.7 1 13.9 1 23.6 14 37 14 37s13-13.4 13-23.1C27 6.7 21.2 1 14 1z" fill="${r}" stroke="#fff" stroke-width="2"/>
    <text x="14" y="18.5" text-anchor="middle" font-size="13" font-weight="700" font-family="Arial,sans-serif" fill="#fff">P</text>
    ${canliOtopark(o) ? '<circle class="pin-canli" cx="23" cy="5" r="4" fill="#1a1a1a" stroke="#fff" stroke-width="1.6"/>' : ""}</svg>`;
  return L.divIcon({ html: svg, className: `pin${secili ? " secili" : ""}`, iconSize: [28, 38], iconAnchor: [14, 37], tooltipAnchor: [0, -32] });
}

/** İşaretin simgesini sadece görünüşü değiştiyse yeniler (simge yenilemek pahalı) */
function isaretSimgesi(m, o, secili) {
  const imza = `${renk(o)}|${secili}|${canliOtopark(o)}`;
  if (m._imza !== imza) { m.setIcon(pinIkonu(o, secili)); m._imza = imza; }
}

/* Haritada çok otopark varken (Türkiye görünümü) her biri ayrı bir P işareti olursa kaydırma ve yakınlaştırma
   kasıyor. Ekranda NOKTA_ESIGI'nden fazla otopark varsa hepsi tek bir canvas'a renkli nokta olarak çizilir;
   yaklaşınca ekrandakiler P işaretine döner. İşaretler bir kez oluşturulur, sonra tekrar kullanılır. */
const NOKTA_ESIGI = 300;
let haritaListesi = [];

function haritaIsaretleriniCiz(otoparklar) {
  haritaListesi = otoparklar;
  gorunurIsaretleriGuncelle();
}

function isaretAl(o) {
  let m = isaretler.get(o.id);
  if (!m) {
    m = L.marker([o.enlem, o.boylam], { icon: pinIkonu(o, o.id === durum.seciliId), keyboard: true, title: o.ad, riseOnHover: true })
      .bindTooltip(kacis(o.ad), { direction: "top" })
      .on("click", () => (masaustu() ? detayAc(o.id) : onizlemeGoster(o.id)));
    m._imza = `${renk(o)}|${o.id === durum.seciliId}|${canliOtopark(o)}`;
    isaretler.set(o.id, m);
  } else {
    isaretSimgesi(m, o, o.id === durum.seciliId);
  }
  return m;
}

function noktaAl(o) {
  const r = RENK_KODU[renk(o)];
  let n = noktalar.get(o.id);
  if (!n) {
    n = L.circleMarker([o.enlem, o.boylam], { renderer: noktaCizici, radius: 5.5, weight: 1.5, color: "#fff", fillColor: r, fillOpacity: 1 })
      .bindTooltip(kacis(o.ad), { direction: "top" })
      .on("click", () => (masaustu() ? detayAc(o.id) : onizlemeGoster(o.id)));
    noktalar.set(o.id, n);
  } else if (n.options.fillColor !== r) {
    n.setStyle({ fillColor: r });
  }
  return n;
}

/** Ekrandaki otopark sayısına göre nokta ya da P işareti gösterir (harita her kaydırılınca çalışır) */
function gorunurIsaretleriGuncelle() {
  const alan = harita.getBounds().pad(0.25);
  const ekranda = haritaListesi.filter((o) => alan.contains([o.enlem, o.boylam]));
  const noktaModu = ekranda.length > NOKTA_ESIGI;

  const pinler = new Set();
  const noktaIdleri = new Set();
  if (noktaModu) {
    for (const o of haritaListesi) {
      noktaIdleri.add(o.id);
      const n = noktaAl(o);
      if (!katmanlar.noktalar.hasLayer(n)) katmanlar.noktalar.addLayer(n);
    }
    // Seçili otopark nokta modunda da P işaretiyle görünür
    const secili = haritaListesi.find((o) => o.id === durum.seciliId);
    if (secili) pinler.add(secili.id);
  } else {
    for (const o of ekranda) pinler.add(o.id);
  }
  for (const o of haritaListesi) {
    if (!pinler.has(o.id)) continue;
    const m = isaretAl(o);
    if (!katmanlar.isaretler.hasLayer(m)) katmanlar.isaretler.addLayer(m);
  }
  for (const [id, m] of isaretler) if (!pinler.has(id) && katmanlar.isaretler.hasLayer(m)) katmanlar.isaretler.removeLayer(m);
  for (const [id, n] of noktalar) if (!noktaIdleri.has(id) && katmanlar.noktalar.hasLayer(n)) katmanlar.noktalar.removeLayer(n);
}
harita.on("moveend", gorunurIsaretleriGuncelle);

const TURKIYE_SINIRI = L.latLngBounds([35.8, 25.7], [42.1, 44.8]);

/** Seçilen ilin dışını sayfa zemin rengiyle örter: haritada sadece il görünür. */
function ilHaritasiniGoster(plaka) {
  if (katmanlar.maske) harita.removeLayer(katmanlar.maske);
  if (katmanlar.sinir) harita.removeLayer(katmanlar.sinir);
  katmanlar.maske = katmanlar.sinir = null;
  harita.invalidateSize();
  harita.setMaxBounds(null);
  harita.setMinZoom(0);

  // İl seçiliyse ilin dışı örtülür, harita sınır dışına kaydırılamaz. Türkiye görünümünde dünya haritası serbesttir.
  const geo = plaka ? durum.sinirlar.get(plaka) : null;
  if (!geo) {
    const liste = gorunenOtoparklar();
    const b = haritaBosluklari();
    if (liste.length && durum.favoriGorunumu) harita.fitBounds(L.latLngBounds(liste.map((o) => [o.enlem, o.boylam])).pad(0.2), { maxZoom: 14, paddingTopLeft: b.solUst, paddingBottomRight: b.sagAlt });
    else harita.fitBounds(TURKIYE_SINIRI, { paddingTopLeft: b.solUst, paddingBottomRight: b.sagAlt, animate: false });
    return;
  }

  const poligonlar = geo.type === "Polygon" ? [geo.coordinates] : geo.coordinates;
  const dunya = [[85, -180], [85, 180], [-85, 180], [-85, -180]];
  const delikler = poligonlar.map((p) => p[0].map(([x, y]) => [y, x]));
  const zemin = getComputedStyle(document.documentElement).getPropertyValue("--zemin").trim() || "#f2f2f0";
  katmanlar.maske = L.polygon([dunya, ...delikler], {
    pane: "maske", renderer: maskeCizici, stroke: false, fillColor: zemin, fillOpacity: 1, interactive: false,
  }).addTo(harita);
  katmanlar.sinir = L.geoJSON(geo, { pane: "maske", renderer: maskeCizici, style: { color: "#1a1a1a", weight: 1.5, fill: false }, interactive: false }).addTo(harita);

  const sinirlar = katmanlar.sinir.getBounds();
  // Animasyonsuz: animasyon sürerken aşağıdaki sınır ayarları yakınlaştırmayı yarıda kesiyordu
  const b = haritaBosluklari();
  harita.fitBounds(sinirlar, { paddingTopLeft: b.solUst, paddingBottomRight: b.sagAlt, animate: false });
  harita.setMinZoom(harita.getBoundsZoom(sinirlar, false, b.solUst.add(b.sagAlt)) - 0.5);
  // Sınır, panellerin kapladığı alanı da içersin (yoksa Leaflet ili panelin arkasına geri çeker)
  harita.setMaxBounds(harita.getBounds().extend(sinirlar).pad(0.15));
}

function benimKonumumuCiz() {
  if (!durum.konum) return;
  if (katmanlar.ben) harita.removeLayer(katmanlar.ben);
  katmanlar.ben = L.marker([durum.konum.enlem, durum.konum.boylam], {
    icon: L.divIcon({ className: "", html: '<div class="ben"></div>', iconSize: [16, 16], iconAnchor: [8, 8] }),
    interactive: false, zIndexOffset: 1000,
  }).addTo(harita);
  el.konumum.hidden = false;
}

/* ================= Filtre ve sıralama ================= */

function filtreDegerleri() {
  return {
    mesafeKm: durum.konum && el.fMesafe.value ? Number(el.fMesafe.value) : null,
    renkler: [...document.querySelectorAll('input[name="f-doluluk"]:checked')].map((i) => i.value),
    ucretsiz: el.fUcretsiz.checked,
    maxFiyat: el.fMaxFiyat.value === "" ? null : Number(el.fMaxFiyat.value),
    acik: el.fAcik.checked,
    tur: el.fTur.value,
    profil: el.fProfil.value,
    yerVar: durum.yerVar,
    arama: aramaMetni(durum.arama).split(" ").filter(Boolean),
  };
}

function aktifFiltreSayisi(f) {
  return [f.mesafeKm, f.renkler.length, f.ucretsiz, f.maxFiyat != null, f.acik, f.tur, f.profil, f.yerVar].filter(Boolean).length;
}

function filtreyeUyar(o, f) {
  if (f.mesafeKm != null && o._uzaklik > f.mesafeKm * 1000) return false;
  if (f.renkler.length && !f.renkler.includes(renk(o))) return false;
  if (f.ucretsiz && !(o.tarife && o.tarife.ucretsiz)) return false;
  if (f.maxFiyat != null && !(o.tarife && o.tarife.ucret_1saat <= f.maxFiyat)) return false;
  if (f.acik && !o.acik_mi) return false;
  if (f.tur && o.tur !== f.tur) return false;
  if (f.profil && o.profil !== f.profil) return false;
  if (f.yerVar && !(o.acik_mi && o.doluluk_orani != null && o.kapasite - o.dolu_sayisi > 0)) return false;
  if (f.arama.length) {
    o._aranan ??= aramaMetni(`${o.ad} ${o.ilce} ${o.adres ?? ""} ${ilAdiBul(o.plaka)}`);
    if (!f.arama.every((kelime) => o._aranan.includes(kelime))) return false;
  }
  return true;
}

const adSirasi = (a, b) => a.ad.localeCompare(b.ad, "tr");
const uzaklikSirasi = (a, b) => (a._uzaklik ?? Infinity) - (b._uzaklik ?? Infinity) || adSirasi(a, b);

const SIRALAMALAR = {
  uzaklik: uzaklikSirasi,
  // En boştan en doluya; eşitse yakın olan önce; kapalılar en sonda
  doluluk: (a, b) => {
    const ka = a.acik_mi ? 0 : 1, kb = b.acik_mi ? 0 : 1;
    if (ka !== kb) return ka - kb;
    const da = a.doluluk_orani ?? Infinity, db = b.doluluk_orani ?? Infinity;
    return da - db || uzaklikSirasi(a, b);
  },
  // Ücretsizler önce; sonra 1 saat ücreti; eşitse günlük ücret; o da eşitse yakın olan önce
  fiyat: (a, b) => {
    const fa = a.tarife ? (a.tarife.ucretsiz ? -1 : a.tarife.ucret_1saat) : Infinity;
    const fb = b.tarife ? (b.tarife.ucretsiz ? -1 : b.tarife.ucret_1saat) : Infinity;
    const ga = a.tarife ? a.tarife.ucret_gunluk : Infinity, gb = b.tarife ? b.tarife.ucret_gunluk : Infinity;
    return fa - fb || ga - gb || uzaklikSirasi(a, b);
  },
};

function gorunenOtoparklar() {
  const f = filtreDegerleri();
  let liste = durum.favoriGorunumu
    ? durum.otoparklar.filter((o) => durum.favoriler.has(o.id))
    : durum.otoparklar.filter((o) => durum.seciliIl == null || o.plaka === durum.seciliIl);
  liste = liste.filter((o) => filtreyeUyar(o, f));
  const anahtar = el.siralama.value === "uzaklik" && !durum.konum ? null : el.siralama.value;
  return liste.sort(anahtar ? SIRALAMALAR[anahtar] : adSirasi);
}

/* ================= Liste ================= */

function yildizDugmesi(o) {
  const fav = durum.favoriler.has(o.id);
  return `<button class="yildiz" data-favori="${o.id}" aria-pressed="${fav}" aria-label="${fav ? t("favoriCikar") : t("favoriEkle")}" title="${fav ? t("favoriCikar") : t("favoriEkle")}">${YILDIZ_SVG}</button>`;
}

function kartHTML(o) {
  const r = renk(o);
  const yer = durum.seciliIl == null ? `${o.ilce ?? ""}, ${ilAdiBul(o.plaka)}` : (o.ilce ?? "");
  // Solda tek büyük bilgi: boş yer sayısı (rengi doluluğu anlatır)
  let sayiYazi, etiket;
  if (r === "gri") { sayiYazi = "–"; etiket = t("kartKapali"); }
  else if (r === "bekliyor") { sayiYazi = "–"; etiket = t("kartVeriYok"); }
  else {
    const bos = o.kapasite - o.dolu_sayisi;
    sayiYazi = sayi(bos);
    etiket = bos > 0 ? t("kartBos") : t("kartDolu");
  }
  const alt = [
    `<span class="${o.acik_mi ? "acik-yazi" : "kapali-yazi"}">${saatKisa(o)}</span>`,
    `<span>${fiyatYazi(o)}</span>`,
  ].join('<span class="ayrac" aria-hidden="true">·</span>');
  return `<li class="kart${o.id === durum.seciliId ? " secili" : ""}" tabindex="0" data-id="${o.id}" aria-label="${kacis(o.ad)}, ${renkAdi(r)}">
    <div class="kart-sayi ${r}"><b>${sayiYazi}</b><span>${etiket}</span></div>
    <div class="kart-govde">
      <h3 class="kart-ad">${kacis(o.ad)}${canliOtopark(o) ? ` ${canliSimge()}` : ""}</h3>
      <div class="kart-yer">${kacis(yer)}${o._uzaklik != null ? ` · <b>${uzaklikYazi(o._uzaklik)}</b>` : ""}</div>
      <div class="kart-alt">${alt}</div>
    </div>
    ${yildizDugmesi(o)}
  </li>`;
}

/** Hızlı filtre düğmelerini filtrelerin gerçek durumuna göre işaretler */
function hizliDugmeleriGuncelle() {
  const durumlar = {
    yer: durum.yerVar,
    acik: el.fAcik.checked,
    ucretsiz: el.fUcretsiz.checked,
    yakin: !!durum.konum && el.fMesafe.value === "5",
  };
  document.querySelectorAll(".hizli-dugme").forEach((b) => b.setAttribute("aria-pressed", String(!!durumlar[b.dataset.hizli])));
}

/** Görünen otoparkların en yeni doluluk zamanı: "Son güncelleme · 3 dk önce" */
function guncellemeYazisi(liste) {
  const zamanlar = liste.filter((o) => o.son_guncelleme && o.doluluk_orani != null).map((o) => new Date(o.son_guncelleme).getTime());
  const p = $("#guncelleme");
  if (!zamanlar.length) { p.hidden = true; return; }
  p.hidden = false;
  p.textContent = t("sonGuncelleme", { z: goreliZaman(Math.max(...zamanlar)) });
}

function listeyiCiz() {
  const liste = gorunenOtoparklar();
  const f = filtreDegerleri();
  const fs = aktifFiltreSayisi(f);
  el.filtreSayisi.hidden = fs === 0;
  el.filtreSayisi.textContent = fs;

  const kapsam = durum.favoriGorunumu ? t("ozetFavori") : durum.seciliIl == null ? t("ozetTurkiye") : ilAdiBul(durum.seciliIl);
  el.ozet.textContent = `${kapsam} · ${t("otoparkSayisi", { n: liste.length })}`;
  const notlar = [];
  if (fs) notlar.push(t("filtreli"));
  if (el.siralama.value === "uzaklik" && !durum.konum) notlar.push(t("konumGerek"));
  if (f.arama.length) notlar.unshift(t("aramaIcin", { q: durum.arama.trim() }));
  el.listeNot.textContent = notlar.join(" · ");
  hizliDugmeleriGuncelle();
  guncellemeYazisi(liste);
  $("#filtre-sonuc").textContent = t("sonuclariGoster", { n: sayi(liste.length) });

  // Aynı görünüm yeniden çiziliyorsa (favori, 5 dakikalık yenileme) kaydırma yeri korunur; değiştiyse başa dönülür
  const gorunum = JSON.stringify([durum.seciliIl, durum.favoriGorunumu, f, el.siralama.value]);
  const ayniGorunum = gorunum === listeParca.gorunum;
  listeParca.gorunum = gorunum;
  listeParca.liste = liste;
  if (!ayniGorunum) el.liste.scrollTop = 0;

  if (!liste.length) {
    listeParca.cizilen = 0;
    let mesaj = t("bosFiltre");
    if (durum.favoriGorunumu && !durum.favoriler.size) mesaj = t("bosFavori");
    else if (!durum.favoriGorunumu && durum.seciliIl != null && !durum.otoparklar.some((o) => o.plaka === durum.seciliIl)) mesaj = ilApiMi(durum.seciliIl) ? t("bosIlCanli") : t("bosIl");
    el.liste.innerHTML = `<li class="bos-mesaj">${mesaj}</li>`;
  } else {
    listeParca.cizilen = Math.min(liste.length, Math.max(LISTE_PARCA, ayniGorunum ? listeParca.cizilen : 0));
    el.liste.innerHTML = liste.slice(0, listeParca.cizilen).map(kartHTML).join("") + listeSonu();
  }
  haritaIsaretleriniCiz(liste);
}

/* Liste önce 20 kart gösterir; altta "20 / 887 otopark gösteriliyor" yazısı ve "+20 daha göster" düğmesi vardır.
   887 kartın hepsini birden çizmek (13 bin sayfa öğesi) her filtrede sayfayı donduruyordu. */
const LISTE_PARCA = 20;
const listeParca = { liste: [], cizilen: 0, gorunum: null };

function listeSonu() {
  const { liste, cizilen } = listeParca;
  if (liste.length <= LISTE_PARCA) return "";
  const kalan = Math.min(LISTE_PARCA, liste.length - cizilen);
  return `<li class="liste-sonu">
    <span>${t("gosterilen", { n: sayi(cizilen), toplam: sayi(liste.length) })}</span>
    ${kalan > 0 ? `<button class="dugme ikincil" type="button" data-daha-fazla>${t("dahaFazla", { n: kalan })}</button>` : ""}
  </li>`;
}

/** "Daha fazla göster": sıradaki 20 kartı ekler */
function listeyeEkle() {
  const { liste, cizilen } = listeParca;
  if (cizilen >= liste.length) return;
  listeParca.cizilen = Math.min(liste.length, cizilen + LISTE_PARCA);
  el.liste.querySelector(".liste-sonu")?.remove();
  el.liste.insertAdjacentHTML("beforeend", liste.slice(cizilen, listeParca.cizilen).map(kartHTML).join("") + listeSonu());
  // Klavyeyle kullanan kişi yeni düğmede kalsın (yoksa odak sayfanın başına düşer)
  el.liste.querySelector("[data-daha-fazla]")?.focus({ preventScroll: true });
}

/* ================= Önizleme (telefonda işarete dokununca) ================= */

function onizlemeGoster(id) {
  const o = durum.otoparklar.find((x) => x.id === id);
  if (!o) return;
  isaretSec(id);
  const kart = kartHTML(o);
  // Kart HTML'indeki gövdeyi ve sayıyı kullan, altına iki düğme ekle
  const gecici = document.createElement("div");
  gecici.innerHTML = kart;
  const li = gecici.firstElementChild;
  el.onizleme.innerHTML = `${li.querySelector(".kart-sayi").outerHTML}${li.querySelector(".kart-govde").outerHTML}
    <button class="kapat" data-onizleme-kapat aria-label="${t("kapat")}"><svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true"><path d="M5 5l14 14M19 5L5 19" stroke="currentColor" stroke-width="2"/></svg></button>
    <div class="onizleme-dugmeler">
      <a class="dugme" href="${yolTarifiLinki(o)}" target="_blank" rel="noopener">${t("konumaGit")}</a>
      <button class="dugme ikincil" data-onizleme-detay="${o.id}">${t("ayrintilar")}</button>
    </div>`;
  el.onizleme.dataset.id = id;
  el.onizleme.hidden = false;
  panelAyarla("kucuk");
}

function onizlemeKapat() {
  if (el.onizleme.hidden) return;
  el.onizleme.hidden = true;
  if (el.detay.hidden) isaretSec(null);
}

/** Haritada seçili işareti büyütür (null: seçimi kaldırır) */
function isaretSec(id) {
  const onceki = durum.seciliId;
  if (onceki != null && onceki !== id) {
    const eski = durum.otoparklar.find((x) => x.id === onceki);
    const m = isaretler.get(onceki);
    if (eski && m) isaretSimgesi(m, eski, false);
  }
  durum.seciliId = id;
  if (id != null) {
    const o = durum.otoparklar.find((x) => x.id === id);
    const m = isaretler.get(id);
    if (o && m) isaretSimgesi(m, o, true);
  }
  gorunurIsaretleriGuncelle();   // noktalar gösteriliyorsa seçili otopark P işaretine döner
}

/* ================= Detay ================= */

function detayAc(id) {
  const o = durum.otoparklar.find((x) => x.id === id);
  if (!o) return;
  const oncekiId = durum.seciliId;
  durum.seciliId = id;
  const r = renk(o);
  const fav = durum.favoriler.has(o.id);
  const tr = o.tarife;
  const s = o.calisma_saatleri;

  const dolulukHTML = o.doluluk_orani == null
    ? `<div class="doluluk-kutu"><b>${t("dolulukBekleniyor")}</b></div>`
    : `<div class="doluluk-kutu ${r}">
        <div class="buyuk-sayi" style="color:${RENK_KODU[r]}">${sayi(o.kapasite - o.dolu_sayisi)}<small>${t("bosYerKisa")}</small></div>
        <div class="olcek ${r}"><i style="width:${Math.min(100, o.doluluk_orani)}%"></i></div>
        <div>${t("yuzdeDolu", { d: Math.round(o.doluluk_orani) })} · ${sayi(o.dolu_sayisi)} / ${sayi(o.kapasite)} ${t("arac")}</div>
        ${o.son_guncelleme ? `<div class="kaynak-not">${t("sonGuncelleme", { z: goreliZaman(o.son_guncelleme) })}</div>` : ""}
      </div>`;

  const tarifeHTML = !tr ? `<p>${t("fiyatYok")}</p>` : tr.ucretsiz ? `<p><b>${t("ucretsizOtopark")}</b></p>` : `
    <table class="tablo"><tbody>
      ${o.ucretsiz_dakika ? `<tr><td>${t("ilkDakika", { n: o.ucretsiz_dakika })}</td><td>${t("ucretsiz")}</td></tr>` : ""}
      <tr><td>${t("saateKadar", { n: 1 })}</td><td>${tl(tr.ucret_1saat)}</td></tr>
      <tr><td>${t("saateKadar", { n: 2 })}</td><td>${tl(tr.ucret_2saat)}</td></tr>
      <tr><td>${t("saateKadar", { n: 4 })}</td><td>${tl(tr.ucret_4saat)}</td></tr>
      <tr><td>${t("gunluk")}</td><td>${tl(tr.ucret_gunluk)}</td></tr>
      ${tr.abonman_aylik ? `<tr><td>${t("abonman")}</td><td>${tl(tr.abonman_aylik)}</td></tr>` : ""}
    </tbody></table>
    <p class="kaynak-not">${tr.kaynak === "gercek" ? t("tarifeGercek") : t("tarifeTahmini")}</p>`;

  const saatHTML = s.yirmi_dort_saat
    ? t("herGun24")
    : `${s.hafta_sonu_acik ? t("herGun") : t("haftaIci")} ${s.acilis}–${s.kapanis}${s.hafta_sonu_acik ? "" : ` · ${t("haftaSonuKapali")}`}`;

  el.detayIcerik.innerHTML = `
    <h2 id="detay-ad">${kacis(o.ad)}${canliOtopark(o) ? ` ${canliSimge()}` : ""}</h2>
    <p class="adres">${kacis(o.adres || `${o.ilce} / ${ilAdiBul(o.plaka)}`)}</p>
    <div class="bilgi-satiri">
      <div><small>${t("durum")}</small><b class="${o.acik_mi ? "acik-yazi" : "kapali-yazi"}">${o.acik_mi ? (s.yirmi_dort_saat ? t("acik24") : t("acikSaat", { a: s.acilis, k: s.kapanis }).split(" · ")[0]) : t("kapali")}</b></div>
      ${o._uzaklik != null ? `<div><small>${t("uzaklik")}</small><b>${uzaklikYazi(o._uzaklik)}</b></div>` : ""}
      <div><small>${t("tur")}</small><b>${t("tur_" + o.tur)}</b></div>
      <div><small>${t("kapasite")}</small><b>${sayi(o.kapasite)}</b></div>
    </div>
    ${dolulukHTML}
    <h3>${t("calismaSaatleri")}</h3>
    <p style="margin:0">${saatHTML}</p>
    <h3>${t("fiyatTarifesi")}</h3>
    ${tarifeHTML}`;

  // Butonlar kaydırınca da görünsün diye içeriğin dışında, panelin altında
  el.detay.querySelector(".detay-dugmeler")?.remove();
  el.detay.insertAdjacentHTML("beforeend", `<div class="detay-dugmeler">
      <a class="dugme" href="${yolTarifiLinki(o)}" target="_blank" rel="noopener">${t("konumaGit")}</a>
      <button class="dugme ikincil" data-favori="${o.id}" aria-pressed="${fav}">${YILDIZ_SVG.replace('width="20" height="20"', 'width="18" height="18"')} ${fav ? t("favoride") : t("favoriButon")}</button>
    </div>`);

  el.onizleme.hidden = true;
  el.listeGorunumu.hidden = true;
  el.detay.hidden = false;
  if (!masaustu()) panelAyarla("tam");
  if (oncekiId !== id) el.detay.scrollTop = 0;

  // Seçili kart ve işaret
  document.querySelectorAll(".kart.secili").forEach((k) => k.classList.remove("secili"));
  document.querySelector(`.kart[data-id="${id}"]`)?.classList.add("secili");
  if (oncekiId != null && oncekiId !== id) {
    const eski = durum.otoparklar.find((x) => x.id === oncekiId);
    const m = isaretler.get(oncekiId);
    if (eski && m) isaretSimgesi(m, eski, false);
  }
  if (isaretler.has(id)) isaretSimgesi(isaretler.get(id), o, true);
  gorunurIsaretleriGuncelle();
  if (oncekiId !== id && masaustu()) harita.panTo([o.enlem, o.boylam], { animate: true });
}

function detayKapat() {
  if (el.detay.hidden) return;
  el.detay.hidden = true;
  el.listeGorunumu.hidden = false;
  isaretSec(null);
  document.querySelectorAll(".kart.secili").forEach((k) => k.classList.remove("secili"));
  // "Listeye dön": liste tam açılır
  if (!masaustu()) panelAyarla("tam");
}

/* ================= Filtre penceresi ================= */

function filtreAc() {
  el.perde.hidden = false;
  el.filtreler.hidden = false;
  $("#filtre-kapat").focus({ preventScroll: true });
}

function filtreKapat() {
  if (el.filtreler.hidden) return;
  el.filtreler.hidden = true;
  el.perde.hidden = true;
  el.filtreAc.focus({ preventScroll: true });
}

/* ================= Favoriler ================= */

function favoriDegistir(id) {
  if (durum.favoriler.has(id)) durum.favoriler.delete(id); else durum.favoriler.add(id);
  favorileriYaz();
  favoriRozeti();
  listeyiCiz();
  if (!el.detay.hidden && durum.seciliId === id) detayAc(id);
}

function favoriRozeti() {
  el.favoriSayisi.hidden = durum.favoriler.size === 0;
  el.favoriSayisi.textContent = durum.favoriler.size;
}

function favoriGorunumuDegistir(acik) {
  durum.favoriGorunumu = acik;
  el.favoriDugme.setAttribute("aria-pressed", String(acik));
  el.ilDugme.disabled = acik;
  ilMenuKapat();
  detayKapat();
  listeyiCiz();
  ilHaritasiniGoster(acik ? null : durum.seciliIl);
}

/* ================= Konum ================= */

function uzakliklariHesapla() {
  for (const o of durum.otoparklar) o._uzaklik = durum.konum ? uzaklikMetre(durum.konum, o) : null;
}

/** sonra: izin alınınca çalışacak iş (ör. "Yakınımda" düğmesi) */
function konumIste(sonra) {
  if (!("geolocation" in navigator)) return;
  navigator.geolocation.getCurrentPosition(
    (p) => {
      const ilkKez = !durum.konum;
      durum.konum = { enlem: p.coords.latitude, boylam: p.coords.longitude };
      uzakliklariHesapla();
      el.fMesafe.disabled = false;
      el.fMesafeNot.hidden = true;
      benimKonumumuCiz();
      if (sonra) { sonra(); return; }
      // Kullanıcı henüz il seçmediyse bulunduğu ili seç
      if (ilkKez && durum.seciliIl == null && !kayitliIl()) {
        for (const [plaka, geo] of durum.sinirlar) {
          if (noktaIcinde(durum.konum.boylam, durum.konum.enlem, geo)) { ilSec(plaka); return; }
        }
      }
      listeyiCiz();
    },
    () => { /* izin verilmedi: uzaklık gösterilmez */ },
    { enableHighAccuracy: true, timeout: 15000, maximumAge: 60000 },
  );
}

/* ================= İl seçimi ================= */

function kayitliIl() {
  try { return Number(localStorage.getItem("otopark-il")) || null; } catch { return null; }
}

function ilSec(plaka) {
  durum.seciliIl = plaka;
  ilDugmeYazisi();
  try { plaka ? localStorage.setItem("otopark-il", plaka) : localStorage.removeItem("otopark-il"); } catch { /* yok say */ }
  detayKapat();
  listeyiCiz();
  ilHaritasiniGoster(durum.favoriGorunumu ? null : plaka);
}

/* ---------- Aramalı il seçici ---------- */

let ilAktif = 0;   // klavyeyle üzerinde durulan satır

function ilDugmeYazisi() {
  $("#il-adi").textContent = durum.seciliIl == null ? t("ilSecin") : ilAdiBul(durum.seciliIl);
}

/** İl listesini (A→Z) arama metnine göre çizer. "16" gibi plaka da aranabilir. */
function ilListesiniDoldur() {
  ilDugmeYazisi();
  const q = aramaMetni(el.ilAra.value).trim();
  // Sıra: plakası tam eşleşen, adı aranan kelimeyle başlayan, adında geçen; kendi içinde A→Z
  const puan = (s) => {
    if (!q) return 0;
    if (/^\d+$/.test(q)) return s.plaka === Number(q) ? 0 : String(s.plaka).padStart(2, "0").startsWith(q) ? 1 : null;
    const ad = aramaMetni(s.ad);
    return ad.startsWith(q) ? 1 : ad.includes(q) ? 2 : null;
  };
  const iller = durum.sehirler
    .map((s) => [s, puan(s)])
    .filter(([, p]) => p != null)
    .sort((a, b) => a[1] - b[1] || a[0].ad.localeCompare(b[0].ad, "tr"))
    .map(([s]) => s);
  const satir = (deger, ad) => {
    const secili = String(durum.seciliIl ?? "") === deger;
    return `<li role="option" id="il-${deger || "tr"}" data-il="${deger}" aria-selected="${secili}" class="il-satir${secili ? " secili" : ""}">
      <span class="il-ad">${kacis(ad)}</span></li>`;
  };
  let html = "";
  if (!q) html += satir("", t("ilSecin"));
  html += iller.map((s) => satir(String(s.plaka), s.ad)).join("");
  el.ilListe.innerHTML = html || `<li class="il-bos">${t("ilBulunamadi")}</li>`;
  ilAktif = Math.max(0, [...el.ilListe.querySelectorAll(".il-satir")].findIndex((l) => l.classList.contains("secili")));
  ilAktifGoster(false);
}

function ilAktifGoster(kaydir = true) {
  const satirlar = [...el.ilListe.querySelectorAll(".il-satir")];
  satirlar.forEach((l, i) => l.classList.toggle("aktif", i === ilAktif));
  const aktif = satirlar[ilAktif];
  el.ilAra.setAttribute("aria-activedescendant", aktif ? aktif.id : "");
  if (aktif && kaydir) aktif.scrollIntoView({ block: "nearest" });
}

function ilMenuAc() {
  el.ilAra.value = "";
  ilListesiniDoldur();
  el.ilMenu.hidden = false;
  el.ustArac.classList.add("menu-acik");   // menü, liste panelinin ve renk açıklamasının önünde dursun
  el.ilDugme.setAttribute("aria-expanded", "true");
  el.ilListe.querySelector(".secili")?.scrollIntoView({ block: "center" });
  el.ilAra.focus({ preventScroll: true });
}

function ilMenuKapat(odak = false) {
  if (el.ilMenu.hidden) return;
  el.ilMenu.hidden = true;
  el.ustArac.classList.remove("menu-acik");
  el.ilDugme.setAttribute("aria-expanded", "false");
  if (odak) el.ilDugme.focus({ preventScroll: true });
}

function ilSecimOlaylari() {
  el.ilDugme.addEventListener("click", () => (el.ilMenu.hidden ? ilMenuAc() : ilMenuKapat()));
  el.ilAra.addEventListener("input", ilListesiniDoldur);
  el.ilAra.addEventListener("keydown", (e) => {
    const satirlar = el.ilListe.querySelectorAll(".il-satir");
    if (e.key === "ArrowDown") { e.preventDefault(); ilAktif = Math.min(satirlar.length - 1, ilAktif + 1); ilAktifGoster(); }
    else if (e.key === "ArrowUp") { e.preventDefault(); ilAktif = Math.max(0, ilAktif - 1); ilAktifGoster(); }
    else if (e.key === "Enter") { e.preventDefault(); satirlar[ilAktif]?.click(); }
    else if (e.key === "Escape") { e.stopPropagation(); ilMenuKapat(true); }
  });
  el.ilListe.addEventListener("click", (e) => {
    const s = e.target.closest(".il-satir");
    if (!s) return;
    ilMenuKapat(true);
    ilSec(s.dataset.il ? Number(s.dataset.il) : null);
  });
  // Menünün dışına tıklanınca kapanır
  document.addEventListener("pointerdown", (e) => {
    if (!el.ilMenu.hidden && !e.target.closest("#il-menu, #il-dugme")) ilMenuKapat();
  });
}

/* ================= Tema ================= */

const sistemKoyu = matchMedia("(prefers-color-scheme: dark)");

function kayitliTema() {
  try { const t = localStorage.getItem("otopark-tema"); return t === "acik" || t === "koyu" ? t : null; } catch { return null; }
}

function temaUygula(tema) {
  document.documentElement.dataset.tema = tema;
  const koyu = tema === "koyu";
  const d = $("#tema-dugme");
  d.setAttribute("aria-pressed", String(koyu));
  d.setAttribute("aria-label", koyu ? t("temaAcigaGec") : t("temaKoyuyaGec"));
  d.title = d.getAttribute("aria-label");
  document.querySelector('meta[name="theme-color"]').content = koyu ? "#161616" : "#E30A17";
  // İl dışını örten maske zemin rengini kullanır: yeni renkle yeniden çiz
  if (durum.sehirler.length) ilHaritasiniGoster(durum.favoriGorunumu ? null : durum.seciliIl);
}

function temaDegistir() {
  const yeni = document.documentElement.dataset.tema === "koyu" ? "acik" : "koyu";
  try { localStorage.setItem("otopark-tema", yeni); } catch { /* yok say */ }
  temaUygula(yeni);
}

/* ================= Dil ================= */

function dilDegistir(yeni) {
  DIL = yeni;
  try { localStorage.setItem("otopark-dil", yeni); } catch { /* yok say */ }
  sabitMetinleriCevir();
  temaUygula(document.documentElement.dataset.tema);
  if (durum.sehirler.length) ilListesiniDoldur();
  listeyiCiz();
  if (!el.detay.hidden && durum.seciliId != null) detayAc(durum.seciliId);
}

/* ================= Olaylar ================= */

function olaylariBagla() {
  $("#dil-dugme").addEventListener("click", () => dilDegistir(DIL === "tr" ? "en" : "tr"));
  ilSecimOlaylari();
  el.siralama.addEventListener("change", listeyiCiz);
  el.favoriDugme.addEventListener("click", () => favoriGorunumuDegistir(!durum.favoriGorunumu));
  $("#tema-dugme").addEventListener("click", temaDegistir);
  // Kullanıcı kendisi seçmediyse cihazın teması değişince site de değişir
  sistemKoyu.addEventListener("change", (e) => { if (!kayitliTema()) temaUygula(e.matches ? "koyu" : "acik"); });

  el.filtreAc.addEventListener("click", filtreAc);
  $("#filtre-kapat").addEventListener("click", filtreKapat);
  $("#filtre-uygula").addEventListener("click", filtreKapat);
  el.perde.addEventListener("click", filtreKapat);
  el.filtreler.addEventListener("input", listeyiCiz);

  // Arama: yazdıkça süzer
  // Her harfte değil, yazmaya kısa bir ara verince arar
  let aramaZamani;
  $("#arama").addEventListener("input", (e) => {
    durum.arama = e.target.value;
    clearTimeout(aramaZamani);
    aramaZamani = setTimeout(listeyiCiz, 150);
  });

  // Hızlı filtreler: filtre panelindeki aynı ayarları açıp kapatır (ikisi hep uyumlu kalır)
  document.querySelectorAll(".hizli-dugme").forEach((b) => b.addEventListener("click", () => {
    const acik = b.getAttribute("aria-pressed") !== "true";
    if (b.dataset.hizli === "yer") durum.yerVar = acik;
    if (b.dataset.hizli === "acik") el.fAcik.checked = acik;
    if (b.dataset.hizli === "ucretsiz") el.fUcretsiz.checked = acik;
    if (b.dataset.hizli === "yakin") {
      if (acik && !durum.konum) { el.listeNot.textContent = t("yakinKonum"); konumIste(() => { el.fMesafe.value = "5"; el.siralama.value = "uzaklik"; listeyiCiz(); }); return; }
      el.fMesafe.value = acik ? "5" : "";
      if (acik) el.siralama.value = "uzaklik";
    }
    listeyiCiz();
  }));
  $("#filtre-temizle").addEventListener("click", () => {
    el.filtreler.querySelectorAll("input[type=checkbox]").forEach((i) => (i.checked = false));
    el.filtreler.querySelectorAll("select").forEach((s) => (s.value = ""));
    el.fMaxFiyat.value = "";
    durum.yerVar = false;
    listeyiCiz();
  });

  // Kart ve yıldız tıklamaları (liste ve detay için tek dinleyici)
  document.addEventListener("click", (e) => {
    if (e.target.closest("[data-daha-fazla]")) { listeyeEkle(); return; }
    const favori = e.target.closest("[data-favori]");
    if (favori) { e.stopPropagation(); favoriDegistir(Number(favori.dataset.favori)); return; }
    if (e.target.closest("[data-onizleme-kapat]")) { onizlemeKapat(); return; }
    const detayDugme = e.target.closest("[data-onizleme-detay]");
    if (detayDugme) { detayAc(Number(detayDugme.dataset.onizlemeDetay)); return; }
    // Önizleme kartının kendisine dokunmak da ayrıntıları açar (düğmeler/linkler hariç)
    if (e.target.closest("#onizleme") && !e.target.closest("a, button")) { detayAc(Number(el.onizleme.dataset.id)); return; }
    const kart = e.target.closest(".kart");
    if (kart) detayAc(Number(kart.dataset.id));
  });
  // Haritanın boş yerine dokununca önizleme kapanır
  harita.on("click", onizlemeKapat);
  el.liste.addEventListener("keydown", (e) => {
    const kart = e.target.closest(".kart");
    if (kart && (e.key === "Enter" || e.key === " ") && e.target === kart) { e.preventDefault(); detayAc(Number(kart.dataset.id)); }
  });

  $("#detay-kapat").addEventListener("click", detayKapat);
  document.addEventListener("keydown", (e) => {
    if (e.key !== "Escape") return;
    if (!el.filtreler.hidden) filtreKapat();
    else if (!el.onizleme.hidden) onizlemeKapat();
    else detayKapat();
  });
  panelSuruklemeBagla();
  // Telefonda "Harita" listeyi aşağı indirir, "Liste" tam açar
  $("#gorunum-dugme").addEventListener("click", () => {
    onizlemeKapat();
    panelAyarla(panelDurumu === "tam" ? "kucuk" : "tam");
  });

  el.konumum.addEventListener("click", () => {
    if (durum.konum) harita.setView([durum.konum.enlem, durum.konum.boylam], Math.max(harita.getZoom(), 14));
  });

  // Telefonu yan çevirince / pencere boyutu değişince haritayı yeniden sığdır
  let yenidenBoyut;
  window.addEventListener("resize", () => {
    clearTimeout(yenidenBoyut);
    yenidenBoyut = setTimeout(() => {
      ustAracOlc();
      panelAyarla(panelDurumu);
      ilHaritasiniGoster(durum.favoriGorunumu ? null : durum.seciliIl);
    }, 200);
  });

  // Açık/kapalı durumu zamanla değişir: her 5 dakikada veriyi tazele
  setInterval(() => guncellemeYazisi(gorunenOtoparklar()), 60 * 1000);
  setInterval(() => veriyiYenile().catch(() => { /* sunucu geçici olarak kapalı: bir sonraki denemede yenilenir */ }), 5 * 60 * 1000);
}

/* ================= Başlangıç ================= */

async function veriyiYenile() {
  const yanit = await fetch(`${API}/api/otoparklar`);
  if (!yanit.ok) throw new Error(`API: ${yanit.status}`);
  durum.otoparklar = await yanit.json();
  if (DEMO) durum.otoparklar.forEach(demoDoluluk);
  uzakliklariHesapla();
  listeyiCiz();
}

async function basla() {
  // Hareket azaltma ayarı açıksa bayrak dalgalanmaz
  if (matchMedia("(prefers-reduced-motion: reduce)").matches) $(".bayrak")?.pauseAnimations();
  sabitMetinleriCevir();
  temaUygula(document.documentElement.dataset.tema);
  el.fMesafe.disabled = true;
  favoriRozeti();
  olaylariBagla();
  if (DEMO) $("#demo-uyari").hidden = false;

  try {
    const [sehirler, sinirlar] = await Promise.all([
      fetch(`${API}/api/sehirler`).then((r) => r.json()),
      fetch("data/iller.geojson").then((r) => (r.ok ? r.json() : { features: [] })).catch(() => ({ features: [] })),
    ]);
    durum.sehirler = sehirler;
    for (const f of sinirlar.features) durum.sinirlar.set(f.properties.plaka, f.geometry);
    ilListesiniDoldur();
    await veriyiYenile();
  } catch (hata) {
    el.ozet.textContent = "";
    el.liste.innerHTML = `<li class="bos-mesaj">${t("yuklenemedi")}<br><small>${kacis(hata.message)}</small></li>`;
    return;
  }

  ustAracOlc();
  panelAyarla("tam");
  // Arama alanının ya da liste başlığının yüksekliği değişirse (dil, yazı tipi, ekran) panel ona uysun
  new ResizeObserver(() => { ustAracOlc(); panelAyarla(panelDurumu); }).observe(el.ustArac);
  const il = kayitliIl();
  ilSec(il && durum.sehirler.some((s) => s.plaka === il) ? il : null);
  konumIste();
  // Yazı tipleri yüklenince ölçüler biraz değişebilir: paneli ve haritayı bir kez daha ayarla
  document.fonts?.ready.then(() => {
    ustAracOlc();
    panelAyarla(panelDurumu);
    ilHaritasiniGoster(durum.favoriGorunumu ? null : durum.seciliIl);
  });
}

basla();
