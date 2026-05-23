unit FontDocument;

interface

uses
  SysUtils, FontTypes;

type
  TFontDocument = class
  private
    FGlyphs: array[0..255] of TFontData;
    FAlphabet: AnsiTurkish;
    FCurrentIndex: Byte;
    FDisplayPx: Integer;
    FFontName: string;
    FFontSize: Integer;
    FBaseline: Integer;
  public
    constructor Create;
    procedure Clear;
    procedure ClearGlyph(Index: Byte);
    procedure SetAlphabet(const WideText: string);
    function CharCodeAt(AlphabetIndex: Byte): Byte;
    function AlphabetLength: Integer;
    function GlyphRef(Index: Byte): PFontData;
    property Alphabet: AnsiTurkish read FAlphabet write FAlphabet;
    property CurrentIndex: Byte read FCurrentIndex write FCurrentIndex;
    property DisplayPx: Integer read FDisplayPx write FDisplayPx;
    property FontName: string read FFontName write FFontName;
    property FontSize: Integer read FFontSize write FFontSize;
    property Baseline: Integer read FBaseline write FBaseline;
  end;

implementation

constructor TFontDocument.Create;
begin
  inherited Create;
  Clear;
  FDisplayPx := 24;
  FFontName := 'Arial';
  FFontSize := 16;
  FBaseline := 0;
  FCurrentIndex := 1;
end;

procedure TFontDocument.Clear;
var
  I, J: Integer;
begin
  FAlphabet := '';
  FCurrentIndex := 1;
  for I := 0 to 255 do
  begin
    FGlyphs[I].Size := 0;
    FGlyphs[I].Offset := 0;
    for J := 0 to GLYPH_COLS - 1 do
      FGlyphs[I].Data[J] := 0;
  end;
end;

procedure TFontDocument.ClearGlyph(Index: Byte);
var
  J: Integer;
begin
  FGlyphs[Index].Size := 0;
  FGlyphs[Index].Offset := 0;
  for J := 0 to GLYPH_COLS - 1 do
    FGlyphs[Index].Data[J] := 0;
end;

procedure TFontDocument.SetAlphabet(const WideText: string);
begin
  FAlphabet := AnsiTurkish(WideText);
end;

function TFontDocument.CharCodeAt(AlphabetIndex: Byte): Byte;
begin
  Result := Byte(FAlphabet[AlphabetIndex]);
end;

function TFontDocument.AlphabetLength: Integer;
begin
  Result := Length(FAlphabet);
end;

function TFontDocument.GlyphRef(Index: Byte): PFontData;
begin
  Result := @FGlyphs[Index];
end;

end.
