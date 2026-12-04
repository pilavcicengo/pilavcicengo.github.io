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

## Menü görseli (PDF/PNG)

- `menu.pdf` (A4) ve `menu.png` — paylaşılabilir menü: https://pilavcicengo.github.io/menu.pdf
- Kaynak `tools/menu-sablon.html`; fiyat değişince orayı da güncelle ve `bash tools/menu-olustur.sh` ile yeniden üret (Chrome gerekir).

## Logo

- `assets/logo/pilavci-cengo-logo-orijinal.png` — işletmenin verdiği orijinal logo (1254 px, siyah köşeli)
- `assets/logo/pilavci-cengo-logo-{1024,512,180}.png` — köşeleri şeffaf kopyalar; `logo-112.webp` sitenin üst çubuğunda
- `assets/icons/` — favicon ve uygulama simgeleri bu logodan üretildi
