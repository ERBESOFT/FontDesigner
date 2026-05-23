object Form1: TForm1
  Left = 417
  Top = 197
  Caption = 'Font Tasar'#305'm v1.6'
  ClientHeight = 769
  ClientWidth = 859
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnResize = FormResize
  OnShow = FormShow
  DesignSize = (
    859
    769)
  PixelsPerInch = 96
  TextHeight = 16
  object Image1: TImage
    Left = 777
    Top = 379
    Width = 64
    Height = 64
    Anchors = [akTop, akRight]
  end
  object Label3: TLabel
    Left = 771
    Top = 305
    Width = 87
    Height = 50
    Alignment = taCenter
    Anchors = [akTop, akRight]
    AutoSize = False
    BiDiMode = bdLeftToRight
    Caption = 'A'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'System'
    Font.Style = [fsBold]
    Font.Quality = fqNonAntialiased
    ParentBiDiMode = False
    ParentFont = False
    Layout = tlCenter
    ExplicitLeft = 504
  end
  object Label2: TLabel
    Left = 771
    Top = 8
    Width = 41
    Height = 16
    Anchors = [akTop, akRight]
    Caption = 'Konum'
    ExplicitLeft = 504
  end
  object Label4: TLabel
    Left = 771
    Top = 79
    Width = 70
    Height = 16
    Anchors = [akTop, akRight]
    Caption = 'Font Boyutu'
    ExplicitLeft = 504
  end
  object Label5: TLabel
    Left = 771
    Top = 148
    Width = 64
    Height = 16
    Anchors = [akTop, akRight]
    Caption = 'Display Px'
    ExplicitLeft = 504
  end
  object LabelAsciKod: TLabel
    Left = 771
    Top = 249
    Width = 87
    Height = 50
    Alignment = taCenter
    Anchors = [akTop, akRight]
    AutoSize = False
    BiDiMode = bdLeftToRight
    Caption = '65'
    Font.Charset = TURKISH_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'System'
    Font.Style = [fsBold]
    Font.Quality = fqNonAntialiased
    ParentBiDiMode = False
    ParentFont = False
    Layout = tlCenter
    ExplicitLeft = 504
  end
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 748
    Height = 697
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelOuter = bvNone
    Caption = 'Panel1'
    Color = clBtnShadow
    Ctl3D = False
    ParentBackground = False
    ParentCtl3D = False
    ShowCaption = False
    TabOrder = 0
    object Image2: TImage
      Left = 0
      Top = 0
      Width = 748
      Height = 697
      Align = alClient
      OnMouseDown = Image2MouseDown
      OnMouseMove = Image2MouseMove
      OnMouseUp = Image2MouseUp
      ExplicitLeft = -48
      ExplicitTop = 40
    end
  end
  object Edit2: TEdit
    Left = 8
    Top = 734
    Width = 748
    Height = 24
    Anchors = [akLeft, akRight, akBottom]
    Font.Charset = TURKISH_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Text = 
      'ABC'#199'DEFG'#286'HI'#304'JKLMNO'#214'PRS'#350'TU'#220'VYZQWXabc'#231'defg'#287'h'#305'ijklmno'#246'prs'#351'tu'#252'vyzqwx' +
      '0123456789.:,;!#$%&()*+-=<>"'#39#39'@?/\[]{}~^_|'#8364#176
    OnChange = Edit2Change
  end
  object ScrollBar1: TScrollBar
    Left = 8
    Top = 711
    Width = 748
    Height = 17
    Anchors = [akLeft, akRight, akBottom]
    Max = 30
    Min = 1
    PageSize = 0
    ParentShowHint = False
    Position = 1
    ShowHint = True
    TabOrder = 2
    OnScroll = ScrollBar1Scroll
  end
  object SpinEdit1: TSpinEdit
    Left = 771
    Top = 30
    Width = 76
    Height = 26
    Anchors = [akTop, akRight]
    MaxValue = 0
    MinValue = 0
    TabOrder = 3
    Value = 0
    OnChange = SpinEdit1Change
  end
  object SpinEdit2: TSpinEdit
    Left = 771
    Top = 101
    Width = 76
    Height = 26
    Anchors = [akTop, akRight]
    MaxValue = 0
    MinValue = 0
    TabOrder = 4
    Value = 10
    OnChange = SpinEdit2Change
  end
  object SpinEdit3: TSpinEdit
    Left = 771
    Top = 170
    Width = 76
    Height = 26
    Anchors = [akTop, akRight]
    MaxValue = 64
    MinValue = 7
    TabOrder = 5
    Value = 24
    OnChange = SpinEdit3Change
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Left = 32
    Top = 40
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Text|*.txt|C Code|*.c'
    Left = 128
    Top = 40
  end
  object MainMenu1: TMainMenu
    Left = 416
    Top = 256
    object Dosya1: TMenuItem
      Caption = 'Dosya'
      object CKoduOlarakKayydet1: TMenuItem
        Caption = 'C Kodu Olarak Kayydet'
        OnClick = Button6Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object A1: TMenuItem
        Caption = 'A'#231
        ShortCut = 16463
        OnClick = Button5Click
      end
      object Kaydet1: TMenuItem
        Caption = 'Kaydet'
        ShortCut = 16467
        OnClick = Button2Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Kapat1: TMenuItem
        Caption = 'Kapat'
        ShortCut = 16499
        OnClick = Kapat1Click
      end
    end
    object Dzen1: TMenuItem
      Caption = 'D'#252'zen'
      object Kes1: TMenuItem
        Caption = 'Kes'
        ShortCut = 16472
        OnClick = Kes1Click
      end
      object Kopyala1: TMenuItem
        Caption = 'Kopyala'
        ShortCut = 16451
        OnClick = Kopyala1Click
      end
      object Yaptr1: TMenuItem
        Caption = 'Yap'#305#351't'#305'r'
        ShortCut = 16470
        OnClick = Yaptr1Click
      end
      object zelYaptr1: TMenuItem
        Caption = #214'zel Yap'#305#351't'#305'r'
        ShortCut = 24662
        OnClick = zelYaptr1Click
      end
    end
    object Font1: TMenuItem
      Caption = 'Font'
      object FontSe1: TMenuItem
        Caption = 'Font Se'#231
        ShortCut = 16454
        OnClick = Button1Click
      end
      object SeiliKaraktereUygula1: TMenuItem
        Caption = 'Se'#231'ili Karaktere Uygula'
        ShortCut = 13
        OnClick = Button4Click
      end
      object OrjinalKarakter1: TMenuItem
        Caption = 'T'#252'm'#252'ne Uygula'
        ShortCut = 16468
        OnClick = OrjinalKarakter1Click
      end
    end
    object Yardm1: TMenuItem
      Caption = 'Yard'#305'm'
      ShortCut = 112
      OnClick = Yardm1Click
    end
  end
end
