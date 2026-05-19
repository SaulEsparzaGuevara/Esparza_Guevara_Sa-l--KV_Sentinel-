unit Forma_Info_Opciones;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TFormaInfoOpciones = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Image4: TImage;
    Image5: TImage;
    Panel5: TPanel;
    Panel6: TPanel;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    BtnTCritica: TButton;
    BtnRegresar: TButton;
    Image6: TImage;
    Image7: TImage;
    BtnProbInc: TButton;
    BtnBateriaRest: TButton;
    BtnTriangInt: TButton;
    procedure BtnTCriticaClick(Sender: TObject);
    procedure BtnRegresarClick(Sender: TObject);
    procedure BtnProbIncClick(Sender: TObject);
    procedure BtnBateriaRestClick(Sender: TObject);
    procedure BtnTriangIntClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormaInfoOpciones: TFormaInfoOpciones;

implementation
uses
  Forma_Info_TCritica,
  Forma_Probabilidad_Incursion,
  Forma_Bateria_Restante,
  Forma_Triangulacion_Intercepcion;

{$R *.dfm}

procedure TFormaInfoOpciones.BtnBateriaRestClick(Sender: TObject);
begin
  FormaBateriaRestante.ShowModal;
end;

procedure TFormaInfoOpciones.BtnProbIncClick(Sender: TObject);
begin
  FormaProbabilidadIncursion.ShowModal;
end;

procedure TFormaInfoOpciones.BtnRegresarClick(Sender: TObject);
begin
  Close;
end;

procedure TFormaInfoOpciones.BtnTCriticaClick(Sender: TObject);
begin
  FormaInfoTCritica.ShowModal;
end;

procedure TFormaInfoOpciones.BtnTriangIntClick(Sender: TObject);
begin
  FormaTriangulacionIntercepcion.ShowModal;
end;

end.
