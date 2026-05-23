unit FontRaster;

interface

uses
  Types, System.UITypes, Graphics, FontTypes, FontDocument;

procedure CaptureGlyphFromCanvas(ADoc: TFontDocument; AlphabetIndex: Byte;
  SourceCanvas: TCanvas);
procedure RenderGlyphToCanvas(ADoc: TFontDocument; AlphabetIndex: Byte;
  TargetCanvas: TCanvas; const GlyphRect: TRect; PosY: Integer);
procedure RenderSystemFontChar(ADoc: TFontDocument; AlphabetIndex: Byte;
  TargetCanvas: TCanvas; const GlyphRect: TRect; const WideChar: string);

implementation

procedure CaptureGlyphFromCanvas(ADoc: TFontDocument; AlphabetIndex: Byte;
  SourceCanvas: TCanvas);
var
  X, Y, R, G, B, Gray: Byte;
  Renk: TColor;
  ColData: UInt64;
  CharCode: Byte;
begin
  CharCode := ADoc.CharCodeAt(AlphabetIndex);
  for X := 0 to GLYPH_COLS - 1 do
  begin
    ColData := 0;
    for Y := 0 to GLYPH_COLS - 1 do
    begin
      Renk := SourceCanvas.Pixels[X, Y];
      if Renk = clGray then
      begin
        ColData := SENTINEL_COLUMN;
        Break;
      end;
      R := Renk;
      G := Renk shr 8;
      B := Renk shr 16;
      Gray := (R + G + B) div 3;
      if Gray < 127 then
        ColData := ColData or (UInt64(1) shl Y);
    end;
    ADoc.GlyphRef(CharCode)^.Data[X] := ColData;
  end;
end;

procedure RenderGlyphToCanvas(ADoc: TFontDocument; AlphabetIndex: Byte;
  TargetCanvas: TCanvas; const GlyphRect: TRect; PosY: Integer);
var
  X, Y: Byte;
  Renk: TColor;
  CharCode: Byte;
begin
  CharCode := ADoc.CharCodeAt(AlphabetIndex);
  Renk := TargetCanvas.Brush.Color;
  TargetCanvas.Brush.Color := clWhite;
  TargetCanvas.FillRect(GlyphRect);
  TargetCanvas.Brush.Color := Renk;
  for X := 0 to GLYPH_COLS - 1 do
  begin
    if ADoc.GlyphRef(CharCode)^.Data[X] = SENTINEL_COLUMN then
    begin
      TargetCanvas.Pixels[X, GLYPH_COLS - 1] := clGray;
      Continue;
    end;
    for Y := 0 to GLYPH_COLS - 1 do
      if (ADoc.GlyphRef(CharCode)^.Data[X] and (UInt64(1) shl Y)) > 0 then
        TargetCanvas.Pixels[X, Y + PosY] := clBlack;
  end;
end;

procedure RenderSystemFontChar(ADoc: TFontDocument; AlphabetIndex: Byte;
  TargetCanvas: TCanvas; const GlyphRect: TRect; const WideChar: string);
begin
  TargetCanvas.Font.Quality := fqNonAntialiased;
  TargetCanvas.Brush.Color := clWhite;
  TargetCanvas.FillRect(GlyphRect);
  TargetCanvas.TextOut(0, ADoc.Baseline, WideChar);
end;

end.
