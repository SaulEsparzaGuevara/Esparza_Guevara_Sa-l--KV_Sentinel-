unit Forma_Triangulacion_Intercepcion;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls;

type
  TFormaTriangulacionIntercepcion = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Button1: TButton;
    Image3: TImage;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormaTriangulacionIntercepcion: TFormaTriangulacionIntercepcion;

implementation

{$R *.dfm}

procedure TFormaTriangulacionIntercepcion.Button1Click(Sender: TObject);
begin
  Close;
end;

end.
