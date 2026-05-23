unit FontIniStorage;

interface

uses
  SysUtils, IniFiles, FontTypes, FontDocument;

procedure SaveToIni(const ADoc: TFontDocument; const Path, WideAlphabet: string);
procedure LoadFromIni(const Path: string; ADoc: TFontDocument; out WideAlphabet: string);

implementation

procedure SaveToIni(const ADoc: TFontDocument; const Path, WideAlphabet: string);
var
  Ini: TIniFile;
  I, J: Byte;
  CharCode: Byte;
begin
  Ini := TIniFile.Create(Path);
  try
    Ini.WriteInteger('Genel', 'HarfSayisi', Length(WideAlphabet));
    Ini.WriteInteger('Genel', 'DisplayPx', ADoc.DisplayPx);
    Ini.WriteString('Font', 'Name', ADoc.FontName);
    Ini.WriteInteger('Font', 'Size', ADoc.FontSize);
    Ini.WriteInteger('Font', 'Position', ADoc.Baseline);

    for I := 1 to Length(WideAlphabet) do
    begin
      CharCode := ADoc.CharCodeAt(I);
      Ini.WriteInteger('Harf' + IntToStr(I), 'Code', CharCode);
      Ini.WriteInteger('Harf' + IntToStr(I), 'WideCode', Ord(WideAlphabet[I]));
      for J := 0 to GLYPH_COLS - 1 do
        Ini.WriteString('Harf' + IntToStr(I), 'FontData' + IntToStr(J),
          IntToHex(ADoc.GlyphRef(CharCode)^.Data[J], 8));
    end;
  finally
    Ini.Free;
  end;
end;

procedure LoadFromIni(const Path: string; ADoc: TFontDocument; out WideAlphabet: string);
var
  Ini: TIniFile;
  HarfSayisi, I, J, Kod: Byte;
  Hex: string;
  WideCode: Word;
begin
  Ini := TIniFile.Create(Path);
  try
    HarfSayisi := Ini.ReadInteger('Genel', 'HarfSayisi', 0);
    ADoc.DisplayPx := Ini.ReadInteger('Genel', 'DisplayPx', 24);
    ADoc.FontName := Ini.ReadString('Font', 'Name', 'Arial');
    ADoc.FontSize := Ini.ReadInteger('Font', 'Size', 16);
    ADoc.Baseline := Ini.ReadInteger('Font', 'Position', 0);

    ADoc.Clear;
    WideAlphabet := '';
    for I := 1 to HarfSayisi do
    begin
      Kod := Ini.ReadInteger('Harf' + IntToStr(I), 'Code', 65);
      WideCode := Ini.ReadInteger('Harf' + IntToStr(I), 'WideCode', Kod);
      WideAlphabet := WideAlphabet + WideChar(WideCode);
      for J := 0 to GLYPH_COLS - 1 do
      begin
        Hex := Ini.ReadString('Harf' + IntToStr(I), 'FontData' + IntToStr(J), '000000');
        ADoc.GlyphRef(Kod)^.Data[J] := StrToUInt64('$' + Hex);
      end;
    end;
    ADoc.SetAlphabet(WideAlphabet);
    ADoc.CurrentIndex := 1;
  finally
    Ini.Free;
  end;
end;

end.
