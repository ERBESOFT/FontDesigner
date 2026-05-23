unit FontCExport;

interface

uses
  SysUtils, Math, FontTypes, FontDocument;

procedure ComputeSizesAndOffsets(ADoc: TFontDocument; DisplayPx: Integer);
procedure ExportToC(const ADoc: TFontDocument; const CFilePath: string; DisplayPx: Integer);

implementation

procedure ComputeSizesAndOffsets(ADoc: TFontDocument; DisplayPx: Integer);
var
  Ilk, Son: Byte;
  I: Byte;
  Offset: UInt64;
  ByteSayisi: Byte;
begin
  ByteSayisi := Ceil(DisplayPx / 8);

  Offset := 0;
  for I := 0 to 255 do
  begin
    Ilk := 0;
    while (ADoc.GlyphRef(I)^.Data[Ilk] = 0) and (Ilk < GLYPH_COLS) do
      Inc(Ilk);
    Son := GLYPH_COLS - 1;
    while (ADoc.GlyphRef(I)^.Data[Son] = 0) and (Son < GLYPH_COLS) do
      Dec(Son);

    if Ilk = GLYPH_COLS then
      ADoc.GlyphRef(I)^.Size := 0
    else
      ADoc.GlyphRef(I)^.Size := ByteSayisi * ((Son - Ilk) + 1);
    ADoc.GlyphRef(I)^.Offset := Offset;
    Offset := Offset + ADoc.GlyphRef(I)^.Size;
  end;
end;

function FontDataCCode(const ADoc: TFontDocument; GlyphIndex: Byte;
  DisplayPx: Integer): string;
var
  Ilk, Son: Byte;
  I: Integer;
  Data: UInt64;
  ByteSayisi: Byte;
  J: Integer;
begin
  ByteSayisi := Ceil(DisplayPx / 8);
  Ilk := 0;
  while (ADoc.GlyphRef(GlyphIndex)^.Data[Ilk] = 0) and (Ilk < GLYPH_COLS) do
    Inc(Ilk);
  Son := GLYPH_COLS - 1;
  while (ADoc.GlyphRef(GlyphIndex)^.Data[Son] = 0) and (Son < GLYPH_COLS) do
    Dec(Son);

  Result := '';
  if Ilk = GLYPH_COLS then
    Exit;

  for I := Ilk to Son do
  begin
    Data := ADoc.GlyphRef(GlyphIndex)^.Data[I];
    if Data = SENTINEL_COLUMN then
      Data := 0;

    for J := 1 to ByteSayisi do
    begin
      Result := Result + '0x' + IntToHex(Data mod 256, 2) + ', ';
      Data := Data shr 8;
    end;
  end;
end;

procedure ExportToC(const ADoc: TFontDocument; const CFilePath: string; DisplayPx: Integer);
var
  Dosya: TextFile;
  I: Byte;
  FileName: string;
begin
  FileName := ExtractFileName(CFilePath);
  FileName := ChangeFileExt(FileName, '');
  ComputeSizesAndOffsets(ADoc, DisplayPx);

  AssignFile(Dosya, ChangeFileExt(CFilePath, '.h'));
  Rewrite(Dosya);
  try
    Writeln(Dosya, '#ifndef INC_FONT_H_');
    Writeln(Dosya, '#define INC_FONT_H_');
    Writeln(Dosya);
    Writeln(Dosya, 'typedef struct' + #$0d#$0a +
      '{' + #$0d#$0a +
      '  unsigned int uiOffset;' + #$0d#$0a +
      '  unsigned char uchSize;' + #$0d#$0a +
      '} tFont;');
    Writeln(Dosya);
    Writeln(Dosya, 'extern const tFont ' + FileName + '[];');
    Writeln(Dosya, 'extern const unsigned char ' + FileName + '_Data[];');
    Writeln(Dosya);
    Writeln(Dosya, '#endif');
  finally
    CloseFile(Dosya);
  end;

  AssignFile(Dosya, CFilePath);
  Rewrite(Dosya);
  try
    Writeln(Dosya, '#include "font.h"');
    Writeln(Dosya);
    Writeln(Dosya, 'const tFont ' + FileName + '[] = {');
    for I := 0 to 255 do
      if I > 31 then
        Writeln(Dosya, '/* ' + AnsiChar(I) + ' */ {' +
          IntToStr(ADoc.GlyphRef(I)^.Offset) + ', ' + IntToStr(ADoc.GlyphRef(I)^.Size) + '},')
      else
        Writeln(Dosya, '/* ' + IntToStr(I) + ' */ {' +
          IntToStr(ADoc.GlyphRef(I)^.Offset) + ', ' + IntToStr(ADoc.GlyphRef(I)^.Size) + '},');
    Writeln(Dosya, '};');
    Writeln(Dosya);
    Writeln(Dosya, 'const unsigned char ' + FileName + '_Data[] = {');
    for I := 0 to 255 do
      if I > 31 then
        Writeln(Dosya, '/* ' + AnsiChar(I) + ' */ ' + FontDataCCode(ADoc, I, DisplayPx))
      else
        Writeln(Dosya, '/* ' + IntToStr(I) + ' */ ' + FontDataCCode(ADoc, I, DisplayPx));
    Writeln(Dosya, '};');
  finally
    CloseFile(Dosya);
  end;
end;

end.
