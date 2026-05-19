object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Forma Coprocesador Matem'#225'tico'
  ClientHeight = 588
  ClientWidth = 879
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Panel2: TPanel
    Left = 0
    Top = 9
    Width = 873
    Height = 61
    Caption = 'Panel2'
    Color = clBackground
    ParentBackground = False
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 8
    Top = 21
    Width = 857
    Height = 41
    Caption = 'Coprocesador Matem'#225'tico (KV_Sentinel)'
    Color = clLime
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -37
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
  end
  object Panel3: TPanel
    Left = 0
    Top = 84
    Width = 873
    Height = 421
    Caption = 'Panel3'
    Color = clBackground
    ParentBackground = False
    TabOrder = 2
    object Panel4: TPanel
      Left = 8
      Top = 13
      Width = 855
      Height = 396
      Color = clLime
      ParentBackground = False
      TabOrder = 0
      object Label1: TLabel
        Left = 40
        Top = 20
        Width = 20
        Height = 54
        Caption = 'a'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -40
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 40
        Top = 92
        Width = 24
        Height = 54
        Caption = 'b'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -40
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 40
        Top = 163
        Width = 18
        Height = 54
        Caption = 'c'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -40
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 40
        Top = 236
        Width = 19
        Height = 54
        Caption = 'y'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -40
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 40
        Top = 312
        Width = 18
        Height = 54
        Caption = 'z'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -40
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object BtnBateriaRest: TButton
        Left = 448
        Top = 210
        Width = 345
        Height = 65
        Caption = 'Bater'#237'a Restante del Robot'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = BtnBateriaRestClick
      end
      object BtnTCritica: TButton
        Left = 448
        Top = 23
        Width = 345
        Height = 65
        Caption = 'C'#225'lculo de Temperatura Cr'#237'tica'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = BtnTCriticaClick
      end
      object BtnProbInc: TButton
        Left = 448
        Top = 113
        Width = 345
        Height = 65
        Caption = 'Probabilidad de Incursi'#243'n'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = BtnProbIncClick
      end
      object BtnTriangInt: TButton
        Left = 448
        Top = 303
        Width = 345
        Height = 65
        Caption = 'Triangulaci'#243'n de Interceptaci'#243'n'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = BtnTriangIntClick
      end
      object EditA: TEdit
        Left = 120
        Top = 23
        Width = 273
        Height = 58
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -37
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object EditB: TEdit
        Left = 120
        Top = 92
        Width = 273
        Height = 58
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -37
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object EditC: TEdit
        Left = 120
        Top = 163
        Width = 273
        Height = 58
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -37
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object EditY: TEdit
        Left = 120
        Top = 236
        Width = 273
        Height = 58
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -37
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object EditZ: TEdit
        Left = 120
        Top = 308
        Width = 273
        Height = 58
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -37
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
    end
  end
  object BtnRegresar: TButton
    Left = 710
    Top = 519
    Width = 161
    Height = 65
    Caption = 'Regresar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -37
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = BtnRegresarClick
  end
  object BtnInfo: TButton
    Left = 430
    Top = 519
    Width = 113
    Height = 65
    Caption = 'Info'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -37
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = BtnInfoClick
  end
  object BtnLimpiar: TButton
    Left = 558
    Top = 519
    Width = 137
    Height = 65
    Caption = 'Limpiar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -37
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = BtnLimpiarClick
  end
end
