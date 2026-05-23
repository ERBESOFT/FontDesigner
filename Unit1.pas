unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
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
begin
  RenderGlyphToCanvas(FDocument, FDocument.CurrentIndex, Image1.Canvas,
    FGlyphRect, PosY);
  RefreshPreview;
end;

procedure TForm1.RenderAndCaptureCurrentGlyph;
begin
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
begin
  LoadFromIni(Path, FDocument, WideAlphabet);
  Edit2.Text := WideAlphabet;
  ScrollBar1.Max := FDocument.AlphabetLength;
  SpinEdit3.Value := FDocument.DisplayPx;
  SpinEdit1.Value := FDocument.Baseline;
  SpinEdit2.Value := FDocument.FontSize;
  ApplyFontToCanvas;
  SpinEdit2Change(nil);
  ShowCurrentGlyph(0);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FDocument := TFontDocument.Create;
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
  SaveDialog1.Title := 'Font Dosyasù Kaydet';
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
  SaveDialog1.Title := 'Font Dosyasù Aù';
  if not SaveDialog1.Execute then
    Exit;
  LoadFile(SaveDialog1.FileName);
end;

procedure TForm1.Button6Click(Sender: TObject);
begin
  SaveDialog1.FilterIndex := 2;
  SaveDialog1.Title := 'C Dosyasù Oluùtur';
  if SaveDialog1.Execute then
    ExportToC(FDocument, SaveDialog1.FileName, SpinEdit3.Value);
end;

procedure TForm1.Edit2Change(Sender: TObject);
begin
  FDocument.SetAlphabet(Edit2.Text);
  ScrollBar1.Max := FDocument.AlphabetLength;
  ScrollBar1.Position := 1;
end;

procedure TForm1.ScrollBar1Scroll(Sender: TObject; ScrollCode: TScrollCode;
  var ScrollPos: Integer);
begin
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
  FDocument.Baseline := SpinEdit1.Value;
  RenderAndCaptureCurrentGlyph;
end;

procedure TForm1.SpinEdit2Change(Sender: TObject);
begin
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
