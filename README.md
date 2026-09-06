# Pilavcı Cengo — Tavuklu Pilav & Ayran

Tuzla Orhanlı'daki Pilavcı Cengo'nun tanıtım sitesi. Statik HTML/CSS/JS, GitHub Pages üzerinde yayınlanır.

**Adres:** https://pilavcicengo.github.io/

## Yapı

- `index.html` — tek sayfa site (menü, yorumlar, konum, WhatsApp sipariş listesi)
- `css/style.css`, `js/main.js` — stil ve etkileşim
- `assets/` — görseller ve ikonlar
- `site.webmanifest`, `robots.txt`, `sitemap.xml`

## Güncelleme

Fiyat değişince hem görünen `mi-price` metnini hem de aynı satırdaki `data-fiyat` değerini güncelle; WhatsApp sipariş listesi `data-fiyat`'tan hesaplar.
