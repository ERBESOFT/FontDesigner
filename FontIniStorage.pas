unit FontIniStorage;

interface

uses
  SysUtils, DateUtils, IniFiles, FontTypes, FontDocument;

procedure SaveToIni(const ADoc: TFontDocument; const Path, WideAlphabet: string);
procedure LoadFromIni(const Path: string; ADoc: TFontDocument; out WideAlphabet: string);

implementation

{$REGION 'agent log'}
const
  DEBUG_LOG_PATH = 'debug-0f2a7f.log';

function JsonEscape(const S: string): string;
begin
  Result := StringReplace(S, '\', '\\', [rfReplaceAll]);
  Result := StringReplace(Result, '"', '\"', [rfReplaceAll]);
end;

procedure DebugLog(const RunId, HypothesisId, Location, Message, Data: string);
var
  F: TextFile;
begin
  AssignFile(F, DEBUG_LOG_PATH);
  if FileExists(DEBUG_LOG_PATH) then
    Append(F)
  else
    Rewrite(F);
  try
    Writeln(F,
      '{"sessionId":"0f2a7f","runId":"' + JsonEscape(RunId) +
      '","hypothesisId":"' + JsonEscape(HypothesisId) +
      '","location":"' + JsonEscape(Location) +
      '","message":"' + JsonEscape(Message) +
      '","data":"' + JsonEscape(Data) +
      '","timestamp":' + IntToStr(DateTimeToUnix(Now, False) * 1000) + '}');
  finally
    CloseFile(F);
  end;
end;
{$ENDREGION}

procedure SaveToIni(const ADoc: TFontDocument; const Path, WideAlphabet: string);
var
  Ini: TIniFile;
  I, J: Byte;
  CharCode: Byte;
begin
  {$REGION 'agent log'}
  DebugLog('run1', 'H5', 'FontIniStorage.pas:LoadFromIni',
    'LoadFromIni entry', 'path=' + Path);
  {$ENDREGION}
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
      if I = 1 then
      begin
        {$REGION 'agent log'}
        DebugLog('run1', 'H5', 'FontIniStorage.pas:LoadFromIni',
          'First glyph loaded from ini',
          'kod=' + IntToStr(Kod) + ';wideCode=' + IntToStr(WideCode) +
          ';firstHex=' + Ini.ReadString('Harf1', 'FontData0', '') +
          ';firstData=' + IntToHex(ADoc.GlyphRef(Kod)^.Data[0], 8));
        {$ENDREGION}
      end;
    end;
    ADoc.SetAlphabet(WideAlphabet);
    ADoc.CurrentIndex := 1;
  finally
    Ini.Free;
  end;
end;

end.
