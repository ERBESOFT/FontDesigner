unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Spin, Buttons, ExtCtrls;

type
  TForm2 = class(TForm)
    Image4: TImage;
    SpeedButton1: TSpeedButton;
    SpinButton1: TSpinButton;
    SpinButton2: TSpinButton;
    Image2: TImage;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

uses Unit1;

{$R *.dfm}

procedure TForm2.FormShow(Sender: TObject);
var
  x,y : integer;
  rect1, Rect3, Rect2 : TRect;
begin
  Rect1.Left := 0;
  Rect1.Top := 0;
  Rect1.Right := 20;
  Rect1.Bottom := 16;
  Rect3.Left := 0;
  Rect3.Top := 0;
  Rect3.Right := 32;
  Rect3.Bottom := 16;
  Rect2.Left := 0;
  Rect2.Top := 0;
  Rect2.Right := 320;
  Rect2.Bottom := 160;
  Image4.Canvas.pen.Color := clBlack;
  Image4.Canvas.FillRect(Rect2);
{
  for y := 1 to 15 do
  begin
    Image4.Canvas.MoveTo(0,y*10);
    Image4.Canvas.LineTo(320,y*10);
  end;
  for x := 1 to 32 do
  begin
    Image4.Canvas.MoveTo(x*10, 0);
    Image4.Canvas.LineTo(x*10, 320);
  end;
 }

 Image4.Canvas.Brush.Color := clBlack;
 Image4.Canvas.FillRect(Rect2);
 Image4.Canvas.Brush.Color := clBlue;
 Image4.Canvas.Pixels[0, 0] := clBlue;
 Image4.Canvas.Pixels[0, 159] := clBlue;
 Image4.Canvas.Pixels[319, 0] := clBlue;
 Image4.Canvas.Pixels[319, 159] := clBlue;
  for y := 0 to 15 do
  begin
    for x := 0 to 31 do
    begin
      Image4.Canvas.Ellipse(x*10, y*10, x*10+10, y*10+10);
    end;
  end;


  Form1.image3.canvas.Brush.color := $00FF1659;
  Form1.image3.canvas.Pen.color := $00FBF0FF;

  Form1.Image3.Canvas.FillRect(Rect3);
  Form1.Image3.Canvas.TextOut(0, 0, Form1.Edit1.Text);
  image2.Canvas.CopyRect(rect2, Form1.Image3.Canvas, rect3);
end;

end.
