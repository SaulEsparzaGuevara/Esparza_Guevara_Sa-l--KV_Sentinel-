unit Forma_Archivos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TFormaArchivos = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Button9: TButton;
    Memo1: TMemo;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
  private
    procedure CargarTXT(const RutaArchivo: string);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormaArchivos: TFormaArchivos;

implementation

{$R *.dfm}

procedure TFormaArchivos.Button1Click(Sender: TObject);
begin
  CargarTXT('C:\emu8086\vdrive\C\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Estatus_LCD.txt');
end;



procedure TFormaArchivos.Button2Click(Sender: TObject);
begin
  CargarTXT('C:\emu8086\vdrive\C\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Reporte_Impresora.txt');
end;

procedure TFormaArchivos.Button3Click(Sender: TObject);
begin
  CargarTXT('C:\emu8086\vdrive\C\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Estatus_Termometro.txt');
end;

procedure TFormaArchivos.Button4Click(Sender: TObject);
begin
  CargarTXT('C:\emu8086\vdrive\C\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Bitacora_Acceso.txt');
end;

procedure TFormaArchivos.Button9Click(Sender: TObject);
begin
 Close;
end;

procedure TFormaArchivos.CargarTXT(const RutaArchivo: string);
begin
  Memo1.Clear;
  if FileExists(RutaArchivo) then
  begin
    Memo1.Lines.LoadFromFile(RutaArchivo, TEncoding.ANSI)
  end
  else
    Memo1.Lines.Add('[ Archivo no encontrado: ' + RutaArchivo + ' ]' + sLineBreak +
                    '[ Ejecuta primero el programa .asm correspondiente. ]');
end;



end.

