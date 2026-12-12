/* Otopark Bilgi Sistemi — frontend
 * Veriyi backend'den (/api) alır; uzaklık, filtre ve sıralama tarayıcıda yapılır.
 * Kullanıcının konumu sunucuya gönderilmez.
 */
"use strict";

// Site backend üzerinden açılırsa aynı adres, dosya olarak açılırsa yerel backend kullanılır.
const API = location.protocol.startsWith("http") ? "" : "http://127.0.0.1:8000";

// ?demo adresiyle açılırsa doluluk rastgele üretilir (canlı veri gelene kadar ekranları test etmek için).
const DEMO = new URLSearchParams(location.search).has("demo");

const ESIK_SARI = 60;     // %60 ve üstü: dolmak üzere
const ESIK_KIRMIZI = 90;  // %90 ve üstü: dolu

const PROFIL_ADLARI = {
  hastane: "Hastane", otogar_havalimani: "Otogar / Havalimanı", universite: "Üniversite",
  is_merkezi: "Belediye / Adliye", carsi: "Çarşı / Merkez", konut: "Konut",
};
const TUR_ADLARI = { acik: "Açık otopark", kapali: "Kapalı otopark", yol_ustu: "Yol üstü" };

const durum = {
  sehirler: [],
  otoparklar: [],
  sinirlar: new Map(),      // plaka -> GeoJSON geometri
  seciliIl: null,           // plaka ya da null (Türkiye geneli)
  sekme: "otoparklar",
  konum: null,              // { enlem, boylam }
  seciliId: null,
  favoriler: new Set(favorileriOku()),
};

const $ = (s) => document.querySelector(s);
const el = {
  ilSecim: $("#il-secim"), siralama: $("#siralama"), liste: $("#liste"), ozet: $("#liste-ozet"),
  filtreAc: $("#filtre-ac"), filtreler: $("#filtreler"), filtreSayisi: $("#filtre-sayisi"),
  fMesafe: $("#f-mesafe"), fMesafeNot: $("#f-mesafe-not"), fUcretsiz: $("#f-ucretsiz"),
  fMaxFiyat: $("#f-max-fiyat"), fAcik: $("#f-acik"), fTur: $("#f-tur"), fProfil: $("#f-profil"),
  detay: $("#detay"), detayIcerik: $("#detay-icerik"), perde: $("#perde"),
  favoriSayisi: $("#favori-sayisi"), konumum: $("#konumum"),
};

/* ================= Yardımcılar ================= */

function kacis(metin) {
  return String(metin ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
}

const sayiBicim = new Intl.NumberFormat("tr-TR");
const ondalikBicim = new Intl.NumberFormat("tr-TR", { minimumFractionDigits: 1, maximumFractionDigits: 1 });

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
  if (km < 10) return `${ondalikBicim.format(km)} km`;
  return `${sayiBicim.format(Math.round(m / 1000))} km`;
}

function tl(deger) { return `${sayiBicim.format(deger)} ₺`; }

/** Otoparkın renk sınıfı: yesil / sari / kirmizi / gri (kapalı) / bekliyor (doluluk henüz yok) */
function renk(o) {
  if (!o.acik_mi) return "gri";
  if (o.doluluk_orani == null) return "bekliyor";
  if (o.doluluk_orani >= ESIK_KIRMIZI) return "kirmizi";
  if (o.doluluk_orani >= ESIK_SARI) return "sari";
  return "yesil";
}
const RENK_KODU = { yesil: "#1e9e5a", sari: "#e0a100", kirmizi: "#d93a3a", gri: "#9aa1ad", bekliyor: "#5b7fb5" };
const RENK_ADI = { yesil: "Boş", sari: "Dolmak üzere", kirmizi: "Dolu", gri: "Kapalı", bekliyor: "Doluluk verisi bekleniyor" };

function saatYazi(o) {
  const s = o.calisma_saatleri;
  if (o.acik_mi) return s.yirmi_dort_saat ? "24 saat açık" : `Açık · ${s.acilis}–${s.kapanis}`;
  const gun = new Date().getDay(); // 0 pazar, 6 cumartesi (kullanıcının saatine göre)
  if ((gun === 0 || gun === 6) && !s.hafta_sonu_acik) return "Kapalı · Hafta sonu kapalı";
  return `Kapalı · Açılış ${s.acilis}`;
}

function fiyatYazi(o) {
  if (!o.tarife) return "Fiyat bilgisi yok";
  if (o.tarife.ucretsiz) return "Ücretsiz";
  return `1 saat ${tl(o.tarife.ucret_1saat)}`;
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

/* ================= Demo doluluk (sadece ?demo ile) ================= */

function demoDoluluk(o) {
  // Otoparka ve 10 dakikalık zaman dilimine göre sabit, sayfa yenilenince değişmeyen rastgele değer
  let x = (o.id * 9301 + Math.floor(Date.now() / 600000) * 49297) % 233280;
  const oran = Math.round((x / 233280) * 100);
  o.dolu_sayisi = Math.round((o.kapasite * oran) / 100);
  o.doluluk_orani = oran;
}

/* ================= Harita ================= */

const harita = L.map("harita", { zoomControl: true, attributionControl: true, zoomSnap: 0.25 });
L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {
  maxZoom: 19,
  attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
}).addTo(harita);
harita.createPane("maske").style.zIndex = 350;   // karolar (200) ile işaretler (600) arası
const maskeCizici = L.svg({ pane: "maske", padding: 1.5 });
harita.setView([39.0, 35.2], 5.5);

const katmanlar = { isaretler: L.layerGroup().addTo(harita), maske: null, sinir: null, ben: null };
const isaretler = new Map(); // otopark id -> L.marker

function pinIkonu(o, secili) {
  const r = RENK_KODU[renk(o)];
  const svg = `<svg width="30" height="40" viewBox="0 0 30 40" aria-hidden="true">
    <path d="M15 1C7.3 1 1 7.2 1 14.9 1 25.3 15 39 15 39s14-13.7 14-24.1C29 7.2 22.7 1 15 1z" fill="${r}" stroke="#fff" stroke-width="2"/>
    <text x="15" y="19.5" text-anchor="middle" font-size="13" font-weight="700" font-family="system-ui,sans-serif" fill="#fff">P</text></svg>`;
  return L.divIcon({ html: svg, className: `pin${secili ? " secili" : ""}`, iconSize: [30, 40], iconAnchor: [15, 39], tooltipAnchor: [0, -34] });
}

function haritaIsaretleriniCiz(otoparklar) {
  katmanlar.isaretler.clearLayers();
  isaretler.clear();
  for (const o of otoparklar) {
    const m = L.marker([o.enlem, o.boylam], { icon: pinIkonu(o, o.id === durum.seciliId), keyboard: true, title: o.ad, riseOnHover: true })
      .bindTooltip(kacis(o.ad), { direction: "top" })
      .on("click", () => detayAc(o.id));
    m.addTo(katmanlar.isaretler);
    isaretler.set(o.id, m);
  }
}

/** Seçilen ilin dışını sayfa arka planıyla örter: haritada sadece il görünür. */
function ilHaritasiniGoster(plaka) {
  if (katmanlar.maske) harita.removeLayer(katmanlar.maske);
  if (katmanlar.sinir) harita.removeLayer(katmanlar.sinir);
  katmanlar.maske = katmanlar.sinir = null;
  harita.invalidateSize();
  harita.setMaxBounds(null);
  harita.setMinZoom(0);

  const geo = plaka ? durum.sinirlar.get(plaka) : null;
  if (!geo) {
    const liste = gorunenOtoparklar();
    if (liste.length && durum.sekme === "favoriler") harita.fitBounds(L.latLngBounds(liste.map((o) => [o.enlem, o.boylam])).pad(0.2), { maxZoom: 14 });
    else harita.setView([39.0, 35.2], window.innerWidth < 600 ? 5 : 6);
    return;
  }

  const poligonlar = geo.type === "Polygon" ? [geo.coordinates] : geo.coordinates;
  const dunya = [[85, -180], [85, 180], [-85, 180], [-85, -180]];
  const delikler = poligonlar.map((p) => p[0].map(([x, y]) => [y, x]));
  const arka = getComputedStyle(document.documentElement).getPropertyValue("--arka").trim() || "#f4f5f7";
  katmanlar.maske = L.polygon([dunya, ...delikler], {
    pane: "maske", renderer: maskeCizici, stroke: false, fillColor: arka, fillOpacity: 1, interactive: false,
  }).addTo(harita);
  katmanlar.sinir = L.geoJSON(geo, { pane: "maske", renderer: maskeCizici, style: { color: "#1f5fbf", weight: 2, fill: false }, interactive: false }).addTo(harita);

  const sinirlar = katmanlar.sinir.getBounds();
  harita.fitBounds(sinirlar, { padding: [12, 12] });
  harita.setMinZoom(harita.getBoundsZoom(sinirlar, false, [12, 12]) - 0.5);
  harita.setMaxBounds(sinirlar.pad(0.15));
}

function benimKonumumuCiz() {
  if (!durum.konum) return;
  if (katmanlar.ben) harita.removeLayer(katmanlar.ben);
  katmanlar.ben = L.marker([durum.konum.enlem, durum.konum.boylam], {
    icon: L.divIcon({ className: "", html: '<div class="ben"></div>', iconSize: [18, 18], iconAnchor: [9, 9] }),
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
  };
}

function aktifFiltreSayisi(f) {
  return [f.mesafeKm, f.renkler.length, f.ucretsiz, f.maxFiyat != null, f.acik, f.tur, f.profil].filter(Boolean).length;
}

function filtreyeUyar(o, f) {
  if (f.mesafeKm != null && o._uzaklik > f.mesafeKm * 1000) return false;
  if (f.renkler.length && !f.renkler.includes(renk(o))) return false;
  if (f.ucretsiz && !(o.tarife && o.tarife.ucretsiz)) return false;
  if (f.maxFiyat != null && !(o.tarife && o.tarife.ucret_1saat <= f.maxFiyat)) return false;
  if (f.acik && !o.acik_mi) return false;
  if (f.tur && o.tur !== f.tur) return false;
  if (f.profil && o.profil !== f.profil) return false;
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
  let liste = durum.sekme === "favoriler"
    ? durum.otoparklar.filter((o) => durum.favoriler.has(o.id))
    : durum.otoparklar.filter((o) => durum.seciliIl == null || o.plaka === durum.seciliIl);
  liste = liste.filter((o) => filtreyeUyar(o, f));
  const anahtar = el.siralama.value === "uzaklik" && !durum.konum ? null : el.siralama.value;
  return liste.sort(anahtar ? SIRALAMALAR[anahtar] : adSirasi);
}

/* ================= Liste ================= */

function kartHTML(o) {
  const r = renk(o);
  const fav = durum.favoriler.has(o.id);
  const doluluk = o.doluluk_orani == null
    ? `<span>Doluluk verisi bekleniyor</span>`
    : `<span><b>%${Math.round(o.doluluk_orani)}</b> dolu · ${sayiBicim.format(o.kapasite - o.dolu_sayisi)} boş yer</span>`;
  const ilAdi = durum.seciliIl == null ? ` · ${kacis(ilAdiBul(o.plaka))}` : "";
  return `<li class="kart ${r}" tabindex="0" data-id="${o.id}" aria-label="${kacis(o.ad)}, ${RENK_ADI[r]}">
    <h3 class="kart-ad">${kacis(o.ad)}</h3>
    <button class="yildiz" data-favori="${o.id}" aria-pressed="${fav}" aria-label="${fav ? "Favorilerden çıkar" : "Favorilere ekle"}">${fav ? "★" : "☆"}</button>
    <div class="kart-alt">${o._uzaklik != null ? `<b>${uzaklikYazi(o._uzaklik)}</b>` : ""}<span>${kacis(o.ilce)}${ilAdi}</span></div>
    ${o.doluluk_orani == null ? "" : `<div class="bar ${r}"><i style="width:${Math.min(100, o.doluluk_orani)}%"></i></div>`}
    <div class="kart-alt">${doluluk}</div>
    <div class="kart-alt"><span class="durum ${o.acik_mi ? "acik" : "kapali"}">${saatYazi(o)}</span><span>${fiyatYazi(o)}</span></div>
  </li>`;
}

function ilAdiBul(plaka) {
  return durum.sehirler.find((s) => s.plaka === plaka)?.ad ?? "";
}

function listeyiCiz() {
  const liste = gorunenOtoparklar();
  const f = filtreDegerleri();
  const fs = aktifFiltreSayisi(f);
  el.filtreSayisi.hidden = fs === 0;
  el.filtreSayisi.textContent = fs;

  let baslik;
  if (durum.sekme === "favoriler") baslik = `${liste.length} favori otopark`;
  else if (durum.seciliIl == null) baslik = `Türkiye genelinde ${liste.length} otopark`;
  else baslik = `${ilAdiBul(durum.seciliIl)}: ${liste.length} otopark`;
  if (fs) baslik += " (filtreli)";
  if (el.siralama.value === "uzaklik" && !durum.konum) baslik += " · Uzaklığa göre sıralamak için konum izni gerekiyor";
  el.ozet.textContent = baslik;

  if (!liste.length) {
    let mesaj = "Filtrelere uyan otopark yok.";
    if (durum.sekme === "favoriler" && !durum.favoriler.size) mesaj = "Henüz favori otoparkın yok. Bir otoparktaki ☆ işaretine dokunarak ekleyebilirsin.";
    else if (durum.seciliIl != null && !durum.otoparklar.some((o) => o.plaka === durum.seciliIl)) mesaj = "Bu ilin otopark verisi henüz eklenmedi.";
    el.liste.innerHTML = `<li class="bos-mesaj">${mesaj}</li>`;
  } else {
    el.liste.innerHTML = liste.map(kartHTML).join("");
  }
  haritaIsaretleriniCiz(liste);
}

/* ================= Detay ================= */

function detayAc(id) {
  const o = durum.otoparklar.find((x) => x.id === id);
  if (!o) return;
  durum.seciliId = id;
  const r = renk(o);
  const fav = durum.favoriler.has(o.id);
  const t = o.tarife;
  const s = o.calisma_saatleri;

  const dolulukHTML = o.doluluk_orani == null
    ? `<div class="doluluk-kutu"><b>Doluluk verisi bekleniyor</b><div class="kaynak-not">Kapasite: ${sayiBicim.format(o.kapasite)} araç</div></div>`
    : `<div class="doluluk-kutu">
        <div class="buyuk-sayi" style="color:${RENK_KODU[r]}">${sayiBicim.format(o.kapasite - o.dolu_sayisi)} <small style="font-size:15px;color:var(--soluk);font-weight:600">boş yer</small></div>
        <div class="bar ${r}"><i style="width:${Math.min(100, o.doluluk_orani)}%"></i></div>
        <div>%${Math.round(o.doluluk_orani)} dolu · ${sayiBicim.format(o.dolu_sayisi)} / ${sayiBicim.format(o.kapasite)} araç</div>
      </div>`;

  const tarifeHTML = !t ? "<p>Fiyat bilgisi yok.</p>" : t.ucretsiz ? "<p><b>Ücretsiz otopark</b></p>" : `
    <table class="tablo"><tbody>
      ${o.ucretsiz_dakika ? `<tr><td>İlk ${o.ucretsiz_dakika} dakika</td><td>Ücretsiz</td></tr>` : ""}
      <tr><td>1 saate kadar</td><td>${tl(t.ucret_1saat)}</td></tr>
      <tr><td>2 saate kadar</td><td>${tl(t.ucret_2saat)}</td></tr>
      <tr><td>4 saate kadar</td><td>${tl(t.ucret_4saat)}</td></tr>
      <tr><td>Günlük</td><td>${tl(t.ucret_gunluk)}</td></tr>
      ${t.abonman_aylik ? `<tr><td>Aylık abonman</td><td>${tl(t.abonman_aylik)}</td></tr>` : ""}
    </tbody></table>
    <p class="kaynak-not">${t.kaynak === "gercek" ? "Belediyenin/işletmenin yayınladığı tarife." : "Tahmini tarife."}</p>`;

  const saatHTML = s.yirmi_dort_saat
    ? "Her gün 24 saat açık"
    : `${s.hafta_sonu_acik ? "Her gün" : "Hafta içi"} ${s.acilis}–${s.kapanis}${s.hafta_sonu_acik ? "" : " · Hafta sonu kapalı"}`;

  el.detayIcerik.innerHTML = `
    <h2 id="detay-ad">${kacis(o.ad)}</h2>
    <p class="adres">${kacis(o.adres || `${o.ilce} / ${ilAdiBul(o.plaka)}`)}</p>
    <div class="detay-rozetler">
      <span class="etiket ${o.acik_mi ? "acik" : "kapali"}">${saatYazi(o)}</span>
      ${o._uzaklik != null ? `<span class="etiket">📍 ${uzaklikYazi(o._uzaklik)}</span>` : ""}
      <span class="etiket">${TUR_ADLARI[o.tur] ?? o.tur}</span>
      <span class="etiket">${PROFIL_ADLARI[o.profil] ?? o.profil}</span>
    </div>
    ${dolulukHTML}
    <h3>Çalışma saatleri</h3>
    <p style="margin:0">${saatHTML}</p>
    <h3>Fiyat tarifesi</h3>
    ${tarifeHTML}
    <div class="detay-butonlar">
      <a class="buton" href="${yolTarifiLinki(o)}" target="_blank" rel="noopener">Konuma git</a>
      <button class="buton ikincil yildiz-buton" data-favori="${o.id}" aria-pressed="${fav}">${fav ? "★ Favoride" : "☆ Favori"}</button>
    </div>`;

  el.detay.hidden = false;
  el.perde.hidden = false;
  el.detay.scrollTop = 0;
  document.querySelectorAll(".pin.secili").forEach((p) => p.classList.remove("secili"));
  isaretler.get(id)?.setIcon(pinIkonu(o, true));
  harita.panTo([o.enlem, o.boylam], { animate: true });
  $("#detay-kapat").focus({ preventScroll: true });
}

function detayKapat() {
  if (el.detay.hidden) return;
  el.detay.hidden = true;
  el.perde.hidden = true;
  const o = durum.otoparklar.find((x) => x.id === durum.seciliId);
  if (o) isaretler.get(o.id)?.setIcon(pinIkonu(o, false));
  durum.seciliId = null;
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

/* ================= Konum ================= */

function uzakliklariHesapla() {
  for (const o of durum.otoparklar) o._uzaklik = durum.konum ? uzaklikMetre(durum.konum, o) : null;
}

function konumIste() {
  if (!("geolocation" in navigator)) return;
  navigator.geolocation.getCurrentPosition(
    (p) => {
      const ilkKez = !durum.konum;
      durum.konum = { enlem: p.coords.latitude, boylam: p.coords.longitude };
      uzakliklariHesapla();
      el.fMesafe.disabled = false;
      el.fMesafeNot.hidden = true;
      benimKonumumuCiz();
      // Kullanıcı henüz il seçmediyse bulunduğu ili seç
      if (ilkKez && durum.seciliIl == null && !kayitliIl()) {
        for (const [plaka, geo] of durum.sinirlar) {
          if (noktaIcinde(durum.konum.boylam, durum.konum.enlem, geo)) { ilSec(plaka); return; }
        }
      }
      listeyiCiz();
    },
    () => { el.fMesafeNot.textContent = "Konum izni verilmediği için kullanılamıyor."; },
    { enableHighAccuracy: true, timeout: 15000, maximumAge: 60000 },
  );
}

/* ================= İl seçimi ================= */

function kayitliIl() {
  try { return Number(localStorage.getItem("otopark-il")) || null; } catch { return null; }
}

function ilSec(plaka) {
  durum.seciliIl = plaka;
  el.ilSecim.value = plaka ?? "";
  try { plaka ? localStorage.setItem("otopark-il", plaka) : localStorage.removeItem("otopark-il"); } catch { /* yok say */ }
  detayKapat();
  listeyiCiz();
  ilHaritasiniGoster(durum.sekme === "favoriler" ? null : plaka);
}

function ilListesiniDoldur() {
  const bolgeler = new Map();
  for (const s of durum.sehirler) {
    if (!bolgeler.has(s.bolge)) bolgeler.set(s.bolge, []);
    bolgeler.get(s.bolge).push(s);
  }
  let html = '<option value="">Türkiye geneli — il seçin</option>';
  for (const [bolge, iller] of bolgeler) {
    html += `<optgroup label="${kacis(bolge)}">`;
    for (const s of iller.sort((a, b) => a.ad.localeCompare(b.ad, "tr"))) {
      html += `<option value="${s.plaka}">${kacis(s.ad)} ${s.otopark_sayisi ? `(${s.otopark_sayisi})` : "(veri yok)"}</option>`;
    }
    html += "</optgroup>";
  }
  el.ilSecim.innerHTML = html;
}

/* ================= Olaylar ================= */

function olaylariBagla() {
  el.ilSecim.addEventListener("change", () => ilSec(el.ilSecim.value ? Number(el.ilSecim.value) : null));
  el.siralama.addEventListener("change", listeyiCiz);

  el.filtreAc.addEventListener("click", () => {
    const acik = el.filtreler.hidden;
    el.filtreler.hidden = !acik;
    el.filtreAc.setAttribute("aria-expanded", String(acik));
  });
  el.filtreler.addEventListener("input", listeyiCiz);
  $("#filtre-temizle").addEventListener("click", () => {
    el.filtreler.querySelectorAll("input[type=checkbox]").forEach((i) => (i.checked = false));
    el.filtreler.querySelectorAll("select").forEach((s) => (s.value = ""));
    el.fMaxFiyat.value = "";
    listeyiCiz();
  });

  document.querySelectorAll(".sekme").forEach((b) => b.addEventListener("click", () => {
    durum.sekme = b.dataset.sekme;
    document.querySelectorAll(".sekme").forEach((x) => {
      x.classList.toggle("aktif", x === b);
      x.setAttribute("aria-selected", String(x === b));
    });
    el.ilSecim.disabled = durum.sekme === "favoriler";
    detayKapat();
    listeyiCiz();
    ilHaritasiniGoster(durum.sekme === "favoriler" ? null : durum.seciliIl);
  }));

  // Kart ve yıldız tıklamaları (liste ve detay için tek dinleyici)
  document.addEventListener("click", (e) => {
    const favori = e.target.closest("[data-favori]");
    if (favori) { e.stopPropagation(); favoriDegistir(Number(favori.dataset.favori)); return; }
    const kart = e.target.closest(".kart");
    if (kart) detayAc(Number(kart.dataset.id));
  });
  el.liste.addEventListener("keydown", (e) => {
    const kart = e.target.closest(".kart");
    if (kart && (e.key === "Enter" || e.key === " ") && e.target === kart) { e.preventDefault(); detayAc(Number(kart.dataset.id)); }
  });

  $("#detay-kapat").addEventListener("click", detayKapat);
  el.perde.addEventListener("click", detayKapat);
  document.addEventListener("keydown", (e) => { if (e.key === "Escape") detayKapat(); });

  el.konumum.addEventListener("click", () => {
    if (durum.konum) harita.setView([durum.konum.enlem, durum.konum.boylam], Math.max(harita.getZoom(), 14));
  });

  // Telefonu yan çevirince / pencere boyutu değişince harita boyutunu güncelle
  let yenidenBoyut;
  window.addEventListener("resize", () => {
    clearTimeout(yenidenBoyut);
    yenidenBoyut = setTimeout(() => ilHaritasiniGoster(durum.sekme === "favoriler" ? null : durum.seciliIl), 200);
  });

  // Açık/kapalı durumu zamanla değişir: her 5 dakikada veriyi tazele
  setInterval(veriyiYenile, 5 * 60 * 1000);
}

/* ================= Başlangıç ================= */

async function veriyiYenile() {
  const yanit = await fetch(`${API}/api/otoparklar`);
  if (!yanit.ok) throw new Error(`API hatası: ${yanit.status}`);
  durum.otoparklar = await yanit.json();
  if (DEMO) durum.otoparklar.forEach(demoDoluluk);
  uzakliklariHesapla();
  listeyiCiz();
}

async function basla() {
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
    el.liste.innerHTML = `<li class="bos-mesaj">Veriler yüklenemedi. Backend çalışıyor mu? (<code>uvicorn main:app</code>)<br><small>${kacis(hata.message)}</small></li>`;
    return;
  }

  const il = kayitliIl();
  ilSec(il && durum.sehirler.some((s) => s.plaka === il) ? il : null);
  konumIste();
}

basla();
