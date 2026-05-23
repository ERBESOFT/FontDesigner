unit FontClipboard;

interface

uses
  SysUtils, Windows, Graphics, Clipbrd, ExtCtrls, FontTypes, FontDocument;

function TryPasteBitmapToImage(Image: TImage): Boolean;
function CopyGlyphHex(const ADoc: TFontDocument): string;
function CutGlyphHex(const ADoc: TFontDocument): string;
procedure PasteGlyphHex(const ADoc: TFontDocument; const HexData: string);
procedure PasteGlyphHexOr(const ADoc: TFontDocument; const HexData: string);

implementation

function TryPasteBitmapToImage(Image: TImage): Boolean;
begin
  Result := Clipboard.HasFormat(CF_BITMAP);
  if Result then
  begin
    Image.Picture.Bitmap.Assign(Clipboard);
    Image.Picture.Bitmap.SetSize(GLYPH_COLS, GLYPH_COLS);
  end;
end;

function GlyphHex(const ADoc: TFontDocument): string;
var
  I: Byte;
  CharCode: Byte;
begin
  Result := '';
  CharCode := ADoc.CharCodeAt(ADoc.CurrentIndex);
  for I := 0 to GLYPH_COLS - 1 do
    Result := Result + IntToHex(ADoc.GlyphRef(CharCode)^.Data[I], 16);
end;

function CopyGlyphHex(const ADoc: TFontDocument): string;
begin
  Result := GlyphHex(ADoc);
  Clipboard.AsText := Result;
end;

function CutGlyphHex(const ADoc: TFontDocument): string;
var
  I: Byte;
  CharCode: Byte;
begin
  CharCode := ADoc.CharCodeAt(ADoc.CurrentIndex);
  Result := GlyphHex(ADoc);
  for I := 0 to GLYPH_COLS - 1 do
    ADoc.GlyphRef(CharCode)^.Data[I] := 0;
  Clipboard.AsText := Result;
end;

procedure PasteGlyphHex(const ADoc: TFontDocument; const HexData: string);
var
  I: Byte;
  CharCode: Byte;
begin
  CharCode := ADoc.CharCodeAt(ADoc.CurrentIndex);
  for I := 0 to GLYPH_COLS - 1 do
    ADoc.GlyphRef(CharCode)^.Data[I] := StrToUInt64('$' + Copy(HexData, 16 * I + 1, 16));
end;

procedure PasteGlyphHexOr(const ADoc: TFontDocument; const HexData: string);
var
  I: Byte;
  CharCode: Byte;
begin
  CharCode := ADoc.CharCodeAt(ADoc.CurrentIndex);
  for I := 0 to GLYPH_COLS - 1 do
    ADoc.GlyphRef(CharCode)^.Data[I] := ADoc.GlyphRef(CharCode)^.Data[I] or
      StrToUInt64('$' + Copy(HexData, 16 * I + 1, 16));
end;

end.
