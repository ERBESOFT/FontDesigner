object FormYardim: TFormYardim
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Yard'#305'm'
  ClientHeight = 338
  ClientWidth = 476
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    Left = 8
    Top = 8
    Width = 451
    Height = 281
    Font.Charset = TURKISH_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = [fsBold, fsItalic]
    Lines.Strings = (
      'Kullan'#305'm'
      '=================='
      'Pencerenin en alt'#305'ndaki alana kullan'#305'lacak karakterler '
      'girilir.'
      'Display Px ile pano y'#252'ksekli'#287'i ayarlan'#305'r.'
      'Bir font se'#231'ildikten sonra boyut ve konum ayar'#305' yap'#305'larak '
      'pano y'#252'ksekli'#287'ine uydurulur.'
      'T'#252'm karakterlere uygulan'#305'r.'
      'D'#252'zg'#252'n g'#246'r'#252'nmeyen karakterler d'#252'zeltilir.'
      ''
      'K'#305'sayollar'
      '=================='
      'Sol Fare Tu'#351'u           : Nokta koyar, '#231'izgi '#231'izer'
      'Sa'#287' Fare Tu'#351'u           : Nokta siler'
      'Orta Fare Tu'#351'u          : Gri nokta koyar (karakterin ba'#351#305'na '
      'yada sonuna bo'#351'luk koymak i'#231'in)'
      'Shift + Sol Fare        : '#304#231'i dolu dikd'#246'rtgen'
      'Shift + Sa'#287' Fare        : Dikd'#246'rtgen silgi'
      'Shift + Alt Fare        : '#199'izgi'
      'Ctrl + Shift + Sa'#287' Fare : Elips '
      'Ctrl + Sol Fare         : Aktif karakteri a'#351'a'#287#305' / yukar'#305' '
      'ta'#351#305'r'
      'Ctrl + F                : Y'#252'kl'#252' fontlardan birini se'#231'ip '
      'aktif karaktere uygular'
      'Enter                   : Se'#231'ili fontu aktif karaktere '
      'uygular'
      'Ctrl + T                : Se'#231'ili fontu t'#252'm karakterlere '
      'uygular'
      'Ctrl + S                : Tasar'#305'm'#305' kaydeder'
      'Ctrl + O                : Kaydedilmi'#351' tasar'#305'm'#305' a'#231'ar'
      'Ctrl + C                : Aktif karakteri panoya kopyalar'
      'Ctrl + V                : Panodaki karakteri aktif karaktere '
      'yap'#305#351't'#305'r'#305'r'
      'Ctrl + X                : Aktif karakteri temizler')
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 0
  end
  object Button1: TButton
    Left = 347
    Top = 296
    Width = 115
    Height = 34
    Cancel = True
    Caption = 'Kapat'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
end
