object FormaAcercaDe: TFormaAcercaDe
  Left = 0
  Top = 0
  Caption = 'Forma Acerca De'
  ClientHeight = 610
  ClientWidth = 656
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
    Width = 651
    Height = 61
    Caption = 'Panel2'
    Color = clBackground
    ParentBackground = False
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 8
    Top = 19
    Width = 637
    Height = 41
    Caption = 'Acerca De (KV_Sentinel)'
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
    Top = 76
    Width = 651
    Height = 453
    Caption = 'Panel3'
    Color = clBackground
    ParentBackground = False
    TabOrder = 2
    object Panel4: TPanel
      Left = 8
      Top = 14
      Width = 637
      Height = 427
      Color = clLime
      ParentBackground = False
      TabOrder = 0
    end
    object Panel5: TPanel
      Left = 24
      Top = 30
      Width = 601
      Height = 395
      Caption = 'Panel3'
      Color = clBackground
      ParentBackground = False
      TabOrder = 1
      object Label1: TLabel
        Left = 176
        Top = 16
        Width = 227
        Height = 41
        Caption = 'Desarrollado Por:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clLime
        Font.Height = -30
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 21
        Top = 244
        Width = 418
        Height = 62
        Caption = 
          '3. Flores '#193'lvarez Jes'#250's Gabriel (23400538)'#13#10'    jegafloresal@itt' +
          'epic.edu.mx'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clLime
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 21
        Top = 160
        Width = 356
        Height = 62
        Caption = 
          '2. Esparza Guevara Sa'#250'l (23400534)'#13#10'    saesparzagu@ittepic.edu.' +
          'mx'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clLime
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 21
        Top = 72
        Width = 553
        Height = 62
        Caption = 
          '1. Bustamante Miramontes Francisco Javier (23400515)'#13#10'    frjabu' +
          'stamantemi@ittepic.edu.mx'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clLime
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 40
        Top = 356
        Width = 521
        Height = 31
        Caption = #169'2026 KV_Sentinel. Todos los Derechos Reservados'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clLime
        Font.Height = -23
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
  end
  object Button1: TButton
    Left = 248
    Top = 544
    Width = 137
    Height = 50
    Caption = 'Regresar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -33
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = Button1Click
  end
end
