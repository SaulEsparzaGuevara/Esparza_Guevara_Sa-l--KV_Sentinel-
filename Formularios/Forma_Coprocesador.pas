unit Forma_Coprocesador;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    BtnBateriaRest: TButton;
    BtnTCritica: TButton;
    BtnProbInc: TButton;
    BtnTriangInt: TButton;
    BtnRegresar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    BtnInfo: TButton;
    BtnLimpiar: TButton;
    EditA: TEdit;
    EditB: TEdit;
    EditC: TEdit;
    EditY: TEdit;
    EditZ: TEdit;
    procedure BtnTCriticaClick(Sender: TObject);
    procedure BtnProbIncClick(Sender: TObject);
    procedure BtnBateriaRestClick(Sender: TObject);
    procedure BtnTriangIntClick(Sender: TObject);
    procedure BtnLimpiarClick(Sender: TObject);
    procedure BtnRegresarClick(Sender: TObject);
    procedure BtnInfoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
uses
  Forma_Info_Opciones;

{$R *.dfm}

procedure TForm1.BtnBateriaRestClick(Sender: TObject);
var
  a, b, c, z: double;  // ← double
  fs: TFormatSettings;
begin
  try
    fs := TFormatSettings.Create;
    fs.DecimalSeparator := '.';
    a := StrToFloat(StringReplace(EditA.Text, ',', '.', []), fs);
    b := StrToFloat(StringReplace(EditB.Text, ',', '.', []), fs);
    c := StrToFloat(StringReplace(EditC.Text, ',', '.', []), fs);
    if c = 0 then
      raise Exception.Create('El gasto (Dato 3) no puede ser cero.');
    asm
      FLD  QWORD PTR [a]
      FLD  QWORD PTR [b]
      FMUL
      FLD  QWORD PTR [c]
      FDIV
      FSTP QWORD PTR [z]
    end;
    EditZ.Text := FloatToStrF(z, ffFixed, 10, 2) + ' Min';
  except
    on E: Exception do
      ShowMessage('Error: ' + E.Message);
  end;
end;

procedure TForm1.BtnInfoClick(Sender: TObject);
begin
  FormaInfoOpciones.ShowModal;
end;

procedure TForm1.BtnLimpiarClick(Sender: TObject);
begin
  EditA.Clear;
  EditB.Clear;
  EditC.Clear;
  EditY.Clear;
  EditZ.Clear;

  EditA.SetFocus;
end;

procedure TForm1.BtnProbIncClick(Sender: TObject);
var
  a, b, y, f_100: double;  // ← double
  fs: TFormatSettings;
begin
  try
    fs := TFormatSettings.Create;
    fs.DecimalSeparator := '.';
    a     := StrToFloat(StringReplace(EditA.Text, ',', '.', []), fs);
    b     := StrToFloat(StringReplace(EditB.Text, ',', '.', []), fs);
    f_100 := 100.0;
    if b = 0 then
      raise Exception.Create('El área (Dato 2) no puede ser cero.');
    asm
      FLD  QWORD PTR [a]
      FLD  QWORD PTR [f_100]
      FMUL
      FSQRT
      FLD  QWORD PTR [b]
      FDIV
      FSTP QWORD PTR [y]
    end;
    EditY.Text := FloatToStrF(y, ffFixed, 10, 2) + ' %';
  except
    on E: Exception do
      ShowMessage('Error: ' + E.Message);
  end;
end;

procedure TForm1.BtnRegresarClick(Sender: TObject);
begin
  Close;
end;

procedure TForm1.BtnTCriticaClick(Sender: TObject);
var
  a, b, y, f_32, f_5, f_9: double;  // ← double, no real
  fs: TFormatSettings;
begin
  try
    fs := TFormatSettings.Create;
    fs.DecimalSeparator := '.';
    a    := StrToFloat(StringReplace(EditA.Text, ',', '.', []), fs);
    b    := StrToFloat(StringReplace(EditB.Text, ',', '.', []), fs);
    f_32 := 32.0;
    f_5  := 5.0;
    f_9  := 9.0;
    asm
      FLD  QWORD PTR [a]
      FLD  QWORD PTR [f_32]
      FSUB
      FLD  QWORD PTR [f_5]
      FMUL
      FLD  QWORD PTR [f_9]
      FDIV
      FLD  QWORD PTR [b]
      FADD
      FSTP QWORD PTR [y]
    end;
    EditY.Text := FloatToStrF(y, ffFixed, 10, 2) + ' °C';
  except
    ShowMessage('Error: Ingrese valores numéricos válidos en Dato 1 y Dato 2.');
  end;
end;

procedure TForm1.BtnTriangIntClick(Sender: TObject);
var
  a, b, c, z, a2, b2: double;  // ← double
  fs: TFormatSettings;
begin
  try
    fs := TFormatSettings.Create;
    fs.DecimalSeparator := '.';
    a := StrToFloat(StringReplace(EditA.Text, ',', '.', []), fs);
    b := StrToFloat(StringReplace(EditB.Text, ',', '.', []), fs);
    c := StrToFloat(StringReplace(EditC.Text, ',', '.', []), fs);
    asm
      FLD  QWORD PTR [a]
      FLD  QWORD PTR [a]
      FMUL
      FSTP QWORD PTR [a2]

      FLD  QWORD PTR [b]
      FLD  QWORD PTR [b]
      FMUL
      FSTP QWORD PTR [b2]

      FLD  QWORD PTR [a2]
      FLD  QWORD PTR [b2]
      FADD
      FSQRT
      FLD  QWORD PTR [c]
      FMUL
      FSTP QWORD PTR [z]
    end;
    EditZ.Text := FloatToStrF(z, ffFixed, 10, 2) + ' m';
  except
    ShowMessage('Error: Ingrese valores numéricos válidos en Dato 1, 2 y 3.');
  end;
end;
end.
