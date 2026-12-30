# FontDesigner

Gömülü sistemler (LCD/OLED ekranlar, mikrodenetleyiciler) için bitmap font tasarlama aracı. Delphi (VCL) ile yazılmıştır.

## Özellikler

- Harf harf piksel tabanlı glyph tasarımı (en fazla 64 sütun)
- Türkçe karakter desteği (Windows-1254 kod sayfası)
- Sistem / TrueType fontlarından glyph üretme ve tuvale çizme (`Fonts/` klasöründe örnek fontlar)
- Glyph kopyala / kes / yapıştır (hex) ve panodan bitmap yapıştırma
- Projeyi INI dosyası olarak kaydetme ve yükleme
- C kaynak koduna (`.c` / `.h`) dışa aktarma (örnek: `Fonts/Crossfit-48px.c`)

## Proje Yapısı

| Dosya | Açıklama |
|---|---|
| `fontdesigner.dpr` / `.dproj` | Delphi proje dosyaları |
| `Unit1.pas/.dfm` | Ana form |
| `Unit2.pas/.dfm`, `yardim.pas/.dfm` | Ek formlar ve yardım ekranı |
| `FontTypes.pas` | Ortak tipler ve sabitler (`TFontData`) |
| `FontDocument.pas` | Font belgesi modeli (`TFontDocument`) |
| `FontRaster.pas` | Glyph ↔ canvas dönüşümü |
| `FontClipboard.pas` | Pano işlemleri |
| `FontIniStorage.pas` | INI kaydet/yükle |
| `FontCExport.pas` | C kodu dışa aktarma |

## Derleme

1. Delphi (RAD Studio) ile `fontdesigner.dproj` dosyasını açın.
2. Hedef platformu Windows seçip derleyin (`Shift+F9`) ve çalıştırın (`F9`).

## Kullanım

1. Alfabeyi belirleyin ve düzenlenecek harfi seçin.
2. Glyph'i piksel piksel çizin ya da bir sistem fontundan aktarın.
3. Projeyi INI olarak kaydedin.
4. Mikrodenetleyici projenizde kullanmak üzere C dosyasına dışa aktarın.

## Lisans

Lisans belirtilmemiştir.
