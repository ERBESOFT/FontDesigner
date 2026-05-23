unit Unit1;

interface

uses
  Windows, Messages, SysUtils, DateUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Spin, Vcl.Menus, Clipbrd,
  FontTypes, FontDocument, FontRaster, FontIniStorage, FontCExport, FontClipboard;

type
  TForm1 = class(TForm)
    Image1: TImage;
    FontDialog1: TFontDialog;
    Panel1: TPanel;
    Image2: TImage;
    Edit2: TEdit;
    SaveDialog1: TSaveDialog;
    Label3: TLabel;
    ScrollBar1: TScrollBar;
    SpinEdit1: TSpinEdit;
    Label2: TLabel;
    SpinEdit2: TSpinEdit;
    Label4: TLabel;
    MainMenu1: TMainMenu;
    Dosya1: TMenuItem;
    A1: TMenuItem;
    Kaydet1: TMenuItem;
    N1: TMenuItem;
    Kapat1: TMenuItem;
    N2: TMenuItem;
    CKoduOlarakKayydet1: TMenuItem;
    Font1: TMenuItem;
    FontSe1: TMenuItem;
    OrjinalKarakter1: TMenuItem;
    SpinEdit3: TSpinEdit;
    Label5: TLabel;
    Kopyala1: TMenuItem;
    Yaptr1: TMenuItem;
    Kes1: TMenuItem;
    SeiliKaraktereUygula1: TMenuItem;
    Dzen1: TMenuItem;
    Yardm1: TMenuItem;
    LabelAsciKod: TLabel;
    zelYaptr1: TMenuItem;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Image2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Image2MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Image2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ScrollBar1Scroll(Sender: TObject; ScrollCode: TScrollCode;
      var ScrollPos: Integer);
    procedure Button6Click(Sender: TObject);
    procedure SpinEdit2Change(Sender: TObject);
    procedure SpinEdit1Change(Sender: TObject);
    procedure Kapat1Click(Sender: TObject);
    procedure SpinEdit3Change(Sender: TObject);
    procedure OrjinalKarakter1Click(Sender: TObject);
    procedure Kopyala1Click(Sender: TObject);
    procedure Yaptr1Click(Sender: TObject);
    procedure Kes1Click(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure Yardm1Click(Sender: TObject);
    procedure zelYaptr1Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    FDocument: TFontDocument;
    FGlyphRect: TRect;
    FPreviewRect: TRect;
    FStartX: Byte;
    FStartY: Byte;
    FxDiv: Double;
    FyDiv: Double;
    FIsLoading: Boolean;
    procedure RefreshPreview;
    procedure ShowCurrentGlyph(PosY: Integer = 0);
    procedure RenderAndCaptureCurrentGlyph;
    procedure ApplyFontToCanvas;
    procedure LoadFile(const Path: string);
    procedure SyncDocumentFromCanvas;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  yardim;

{$R *.DFM}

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

procedure TForm1.RefreshPreview;
var
  X, Y: Byte;
begin
  Image2.Canvas.CopyRect(FPreviewRect, Image1.Canvas, FGlyphRect);

  Image2.Canvas.Pen.Color := clGray;
  Image2.Canvas.MoveTo(0, 0);
  Image2.Canvas.LineTo(FPreviewRect.Width, 0);
  for Y := 1 to GLYPH_COLS - 1 do
  begin
    Image2.Canvas.MoveTo(0, Round(Y * FyDiv));
    Image2.Canvas.LineTo(FPreviewRect.Width, Round(Y * FyDiv));
  end;
  Image2.Canvas.MoveTo(0, FPreviewRect.Height);
  Image2.Canvas.LineTo(FPreviewRect.Width, FPreviewRect.Height);

  Image2.Canvas.MoveTo(0, 0);
  Image2.Canvas.LineTo(0, FPreviewRect.Height);
  for X := 1 to GLYPH_COLS - 1 do
  begin
    Image2.Canvas.MoveTo(Round(X * FxDiv), 0);
    Image2.Canvas.LineTo(Round(X * FxDiv), FPreviewRect.Height);
  end;
  Image2.Canvas.MoveTo(FPreviewRect.Width, 0);
  Image2.Canvas.LineTo(FPreviewRect.Width, FPreviewRect.Height);

  Image2.Canvas.Pen.Color := clBlue;
  Image2.Canvas.MoveTo(0, Round(FyDiv * SpinEdit3.Value));
  Image2.Canvas.LineTo(FPreviewRect.Width, Round(FyDiv * SpinEdit3.Value));
end;

procedure TForm1.ShowCurrentGlyph(PosY: Integer);
var
  CharText: string;
begin
  if (FDocument.CurrentIndex >= 1) and (FDocument.CurrentIndex <= Length(Edit2.Text)) then
    CharText := Edit2.Text[FDocument.CurrentIndex]
  else
    CharText := '<out_of_range>';
  {$REGION 'agent log'}
  DebugLog('run1', 'H4', 'Unit1.pas:ShowCurrentGlyph',
    'Rendering glyph from loaded data',
    'index=' + IntToStr(FDocument.CurrentIndex) + ';char=' + CharText);
  {$ENDREGION}
  RenderGlyphToCanvas(FDocument, FDocument.CurrentIndex, Image1.Canvas,
    FGlyphRect, PosY);
  RefreshPreview;
end;

procedure TForm1.RenderAndCaptureCurrentGlyph;
var
  CharText: string;
begin
  if (FDocument.CurrentIndex >= 1) and (FDocument.CurrentIndex <= Length(Edit2.Text)) then
    CharText := Edit2.Text[FDocument.CurrentIndex]
  else
    CharText := '<out_of_range>';
  {$REGION 'agent log'}
  DebugLog('run1', 'H1', 'Unit1.pas:RenderAndCaptureCurrentGlyph',
    'Rendering system font and overwriting glyph data',
    'index=' + IntToStr(FDocument.CurrentIndex) + ';char=' + CharText + ';font=' + Image1.Canvas.Font.Name);
  {$ENDREGION}
  RenderSystemFontChar(FDocument, FDocument.CurrentIndex, Image1.Canvas,
    FGlyphRect, Edit2.Text[FDocument.CurrentIndex]);
  RefreshPreview;
  CaptureGlyphFromCanvas(FDocument, FDocument.CurrentIndex, Image1.Canvas);
end;

procedure TForm1.ApplyFontToCanvas;
begin
  Image1.Canvas.Brush.Color := clWhite;
  Image1.Canvas.Font.Color := clBlack;
  Image1.Canvas.Pen.Color := clBlack;
  Image1.Canvas.Font.Name := FDocument.FontName;
  Image1.Canvas.Font.Height := SpinEdit2.Value;
  Image1.Canvas.Font.Charset := DEFAULT_CHARSET;
end;

procedure TForm1.SyncDocumentFromCanvas;
begin
  FDocument.FontName := Image1.Canvas.Font.Name;
  FDocument.FontSize := Image1.Canvas.Font.Size;
  FDocument.Baseline := SpinEdit1.Value;
  FDocument.DisplayPx := SpinEdit3.Value;
end;

procedure TForm1.LoadFile(const Path: string);
var
  WideAlphabet: string;
  FirstChar: string;
  FirstCode: Byte;
  BeforeData0: string;
  AfterData0: string;
begin
  {$REGION 'agent log'}
  DebugLog('run1', 'H2', 'Unit1.pas:LoadFile',
    'LoadFile entry',
    'path=' + Path);
  {$ENDREGION}
  LoadFromIni(Path, FDocument, WideAlphabet);
  Edit2.Text := WideAlphabet;
  if Length(WideAlphabet) > 0 then
    FirstChar := WideAlphabet[1]
  else
    FirstChar := '<empty>';
  if Length(WideAlphabet) > 0 then
    FirstCode := FDocument.CharCodeAt(1)
  else
    FirstCode := 0;
  BeforeData0 := IntToHex(FDocument.GlyphRef(FirstCode)^.Data[0], 8);
  {$REGION 'agent log'}
  DebugLog('run1', 'H2', 'Unit1.pas:LoadFile',
    'After LoadFromIni and Edit2 assign',
    'alphabetLength=' + IntToStr(Length(WideAlphabet)) + ';firstChar=' + FirstChar + ';currentIndex=' + IntToStr(FDocument.CurrentIndex));
  {$ENDREGION}
  ScrollBar1.Max := FDocument.AlphabetLength;
  FIsLoading := True;
  try
    SpinEdit3.Value := FDocument.DisplayPx;
    SpinEdit1.Value := FDocument.Baseline;
    SpinEdit2.Value := FDocument.FontSize;
    ApplyFontToCanvas;
  finally
    FIsLoading := False;
  end;
  AfterData0 := IntToHex(FDocument.GlyphRef(FirstCode)^.Data[0], 8);
  {$REGION 'agent log'}
  DebugLog('run3', 'H7', 'Unit1.pas:LoadFile',
    'Glyph data comparison around SpinEdit2Change',
    'firstCode=' + IntToStr(FirstCode) + ';beforeData0=' + BeforeData0 + ';afterData0=' + AfterData0);
  {$ENDREGION}
  ShowCurrentGlyph(0);
  ScrollBar1.Position := FDocument.CurrentIndex;
  if (FDocument.CurrentIndex >= 1) and (FDocument.CurrentIndex <= Length(Edit2.Text)) then
  begin
    Label3.Caption := Edit2.Text[FDocument.CurrentIndex];
    LabelAsciKod.Caption := IntToStr(FDocument.CharCodeAt(FDocument.CurrentIndex));
  end;
  {$REGION 'agent log'}
  DebugLog('run2', 'H6', 'Unit1.pas:LoadFile',
    'UI labels after load/render',
    'label3=' + Label3.Caption + ';asciiLabel=' + LabelAsciKod.Caption +
    ';expectedChar=' + FirstChar);
  {$ENDREGION}
  {$REGION 'agent log'}
  DebugLog('post-fix', 'H6', 'Unit1.pas:LoadFile',
    'UI labels synced to current glyph',
    'currentIndex=' + IntToStr(FDocument.CurrentIndex) + ';label3=' + Label3.Caption +
    ';asciiLabel=' + LabelAsciKod.Caption);
  {$ENDREGION}
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FDocument := TFontDocument.Create;
  FIsLoading := False;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FDocument.Free;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  if not FontDialog1.Execute then
    Exit;

  FDocument.FontName := FontDialog1.Font.Name;
  ApplyFontToCanvas;
  RenderAndCaptureCurrentGlyph;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  SaveDialog1.FilterIndex := 1;
  SaveDialog1.Title := 'Font Dosyas Kaydet';
  if not SaveDialog1.Execute then
    Exit;

  SyncDocumentFromCanvas;
  SaveToIni(FDocument, SaveDialog1.FileName, Edit2.Text);
  FDocument.CurrentIndex := 1;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  RenderAndCaptureCurrentGlyph;
  SpinEdit1.Enabled := True;
  SpinEdit2.Enabled := True;
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  SaveDialog1.FilterIndex := 1;
  SaveDialog1.Title := 'Font Dosyas A';
  if not SaveDialog1.Execute then
    Exit;
  LoadFile(SaveDialog1.FileName);
end;

procedure TForm1.Button6Click(Sender: TObject);
begin
  SaveDialog1.FilterIndex := 2;
  SaveDialog1.Title := 'C Dosyas Olutur';
  if SaveDialog1.Execute then
    ExportToC(FDocument, SaveDialog1.FileName, SpinEdit3.Value);
end;

procedure TForm1.Edit2Change(Sender: TObject);
var
  FirstChar: string;
begin
  FDocument.SetAlphabet(Edit2.Text);
  ScrollBar1.Max := FDocument.AlphabetLength;
  ScrollBar1.Position := 1;
  if Length(Edit2.Text) > 0 then
    FirstChar := Edit2.Text[1]
  else
    FirstChar := '<empty>';
  {$REGION 'agent log'}
  DebugLog('run1', 'H3', 'Unit1.pas:Edit2Change',
    'Alphabet updated from Edit2',
    'length=' + IntToStr(Length(Edit2.Text)) + ';firstChar=' + FirstChar + ';currentIndex=' + IntToStr(FDocument.CurrentIndex));
  {$ENDREGION}
end;

procedure TForm1.ScrollBar1Scroll(Sender: TObject; ScrollCode: TScrollCode;
  var ScrollPos: Integer);
begin
  {$REGION 'agent log'}
  DebugLog('run1', 'H2', 'Unit1.pas:ScrollBar1Scroll',
    'ScrollBar changed selection',
    'scrollPos=' + IntToStr(ScrollPos) + ';scrollCode=' + IntToStr(Ord(ScrollCode)));
  {$ENDREGION}
  FDocument.CurrentIndex := ScrollPos;
  ShowCurrentGlyph(0);
  Label3.Caption := Edit2.Text[FDocument.CurrentIndex];
  LabelAsciKod.Caption := IntToStr(FDocument.CharCodeAt(FDocument.CurrentIndex));
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  Image2.Picture.Bitmap.SetSize(Panel1.Width, Panel1.Height);
  FPreviewRect.Width := Image2.Width;
  FPreviewRect.Height := Image2.Height;
  FxDiv := FPreviewRect.Width / 64.0;
  FyDiv := FPreviewRect.Height / 64.0;
  RefreshPreview;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  FGlyphRect.Left := 0;
  FGlyphRect.Top := 0;
  FGlyphRect.Width := GLYPH_COLS;
  FGlyphRect.Height := GLYPH_COLS;
  FPreviewRect.Left := 0;
  FPreviewRect.Top := 0;
  FPreviewRect.Width := Image2.Width;
  FPreviewRect.Height := Image2.Height;
  FxDiv := FPreviewRect.Width / 64.0;
  FyDiv := FPreviewRect.Height / 64.0;
  Image2.Canvas.Pen.Color := clGray;

  Image1.Canvas.Brush.Color := clWhite;
  Image1.Canvas.Pen.Color := clBlack;
  Image1.Canvas.FillRect(FGlyphRect);
  RefreshPreview;

  FDocument.SetAlphabet(Edit2.Text);
  ScrollBar1.Max := FDocument.AlphabetLength;

  if ParamStr(1) <> '' then
    LoadFile(ParamStr(1));
end;

procedure TForm1.SpinEdit1Change(Sender: TObject);
begin
  if FIsLoading then
    Exit;
  FDocument.Baseline := SpinEdit1.Value;
  RenderAndCaptureCurrentGlyph;
end;

procedure TForm1.SpinEdit2Change(Sender: TObject);
begin
  if FIsLoading then
    Exit;
  Image1.Canvas.Font.Height := SpinEdit2.Value;
  FDocument.FontSize := SpinEdit2.Value;
  RenderAndCaptureCurrentGlyph;
end;

procedure TForm1.SpinEdit3Change(Sender: TObject);
begin
  FDocument.DisplayPx := SpinEdit3.Value;
  RefreshPreview;
end;

procedure TForm1.Yaptr1Click(Sender: TObject);
begin
  if TryPasteBitmapToImage(Image1) then
  begin
    RefreshPreview;
    CaptureGlyphFromCanvas(FDocument, FDocument.CurrentIndex, Image1.Canvas);
    SpinEdit1.Enabled := True;
    SpinEdit2.Enabled := True;
  end
  else
  begin
    try
      PasteGlyphHex(FDocument, Clipboard.AsText);
    except
    end;
  end;
  ShowCurrentGlyph(0);
end;

procedure TForm1.Yardm1Click(Sender: TObject);
begin
  FormYardim.ShowModal;
end;

procedure TForm1.zelYaptr1Click(Sender: TObject);
begin
  if TryPasteBitmapToImage(Image1) then
  begin
    RefreshPreview;
    CaptureGlyphFromCanvas(FDocument, FDocument.CurrentIndex, Image1.Canvas);
    SpinEdit1.Enabled := True;
    SpinEdit2.Enabled := True;
  end
  else
  begin
    try
      PasteGlyphHexOr(FDocument, Clipboard.AsText);
    except
    end;
    ShowCurrentGlyph(0);
  end;
end;

procedure TForm1.Image2MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  SpinEdit1.Enabled := False;
  SpinEdit2.Enabled := False;

  FStartX := Trunc(X / FxDiv);
  FStartY := Trunc(Y / FyDiv);
  Image1.Canvas.MoveTo(FStartX, FStartY);

  if ssLeft in Shift then
  begin
    Image1.Canvas.Pen.Color := clBlack;
    Image1.Canvas.Brush.Color := clBlack;
    Image1.Canvas.Pixels[FStartX, FStartY] := clBlack;
  end
  else if ssRight in Shift then
  begin
    Image1.Canvas.Pen.Color := clWhite;
    Image1.Canvas.Brush.Color := clWhite;
    Image1.Canvas.Pixels[FStartX, FStartY] := clWhite;
  end;
  if ssMiddle in Shift then
    Image1.Canvas.Pixels[FStartX, FStartY] := clGray;

  RefreshPreview;
end;

procedure TForm1.Image2MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  if (not (ssLeft in Shift)) and (not (ssRight in Shift)) then
    Exit;

  if (ssShift in Shift) and (ssCtrl in Shift) then
  begin
    ShowCurrentGlyph(0);
    Image1.Canvas.Brush.Color := clWhite;
    Image1.Canvas.Ellipse(FStartX, FStartY, Trunc(X / FxDiv) + 1,
      Trunc(Y / FyDiv) + 1);
  end
  else if ssShift in Shift then
  begin
    ShowCurrentGlyph(0);
    Image1.Canvas.Rectangle(FStartX, FStartY, Trunc(X / FxDiv) + 1,
      Trunc(Y / FyDiv) + 1);
  end
  else if ssAlt in Shift then
  begin
    ShowCurrentGlyph(0);
    Image1.Canvas.MoveTo(FStartX, FStartY);
    Image1.Canvas.LineTo(Trunc(X / FxDiv) + 1, Trunc(Y / FyDiv) + 1);
  end
  else if ssCtrl in Shift then
    ShowCurrentGlyph(Trunc(Y / FyDiv) - FStartY)
  else
  begin
    Image1.Canvas.LineTo(Trunc(X / FxDiv), Trunc(Y / FyDiv));
    Image1.Canvas.Pixels[Trunc(X / FxDiv), Trunc(Y / FyDiv)] :=
      Image1.Canvas.Pen.Color;
  end;
  RefreshPreview;
end;

procedure TForm1.Image2MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  CaptureGlyphFromCanvas(FDocument, FDocument.CurrentIndex, Image1.Canvas);
end;

procedure TForm1.Kapat1Click(Sender: TObject);
begin
  Close;
end;

procedure TForm1.Kes1Click(Sender: TObject);
begin
  CutGlyphHex(FDocument);
  ShowCurrentGlyph(0);
end;

procedure TForm1.Kopyala1Click(Sender: TObject);
begin
  CopyGlyphHex(FDocument);
end;

procedure TForm1.OrjinalKarakter1Click(Sender: TObject);
var
  I: Integer;
begin
  for I := 1 to FDocument.AlphabetLength do
  begin
    FDocument.CurrentIndex := I;
    RenderAndCaptureCurrentGlyph;
  end;

  FDocument.CurrentIndex := 1;
  RenderSystemFontChar(FDocument, FDocument.CurrentIndex, Image1.Canvas,
    FGlyphRect, Edit2.Text[FDocument.CurrentIndex]);
  RefreshPreview;
  Label3.Caption := FDocument.Alphabet[FDocument.CurrentIndex];
end;

end.
