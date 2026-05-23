program fontdesigner;

uses
  Forms,
  FontTypes in 'FontTypes.pas',
  FontDocument in 'FontDocument.pas',
  FontRaster in 'FontRaster.pas',
  FontIniStorage in 'FontIniStorage.pas',
  FontCExport in 'FontCExport.pas',
  FontClipboard in 'FontClipboard.pas',
  Unit1 in 'Unit1.pas' {Form1},
  Vcl.Themes,
  Vcl.Styles,
  yardim in 'yardim.pas' {FormYardim};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TFormYardim, FormYardim);
  Application.Run;
end.
