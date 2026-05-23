unit FontTypes;

interface

type
  TFontData = record
    Data: array[0..63] of UInt64;
    Size: Word;
    Offset: Word;
  end;

  PFontData = ^TFontData;

  AnsiTurkish = type AnsiString(1254);

const
  GLYPH_COLS = 64;
  SENTINEL_COLUMN = UInt64($55555555);

implementation

end.
