unit Forma_Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.jpeg, Vcl.Imaging.pngimage, Winapi.ShellAPI;

type
  TFormaPrincipal = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    BtnTermometro: TButton;
    BtnLCD: TButton;
    BtnPrinter: TButton;
    BtnArchivos: TButton;
    BtnCoprocesador: TButton;
    BtnVideos: TButton;
    BtnLogin: TButton;
    Panel5: TPanel;
    Panel6: TPanel;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    BtnAcercaDe: TButton;
    BtnSalir: TButton;
    procedure BtnSalirClick(Sender: TObject);
    procedure BtnLCDClick(Sender: TObject);
    procedure BtnPrinterClick(Sender: TObject);
    procedure BtnLoginClick(Sender: TObject);
    procedure BtnTermometroClick(Sender: TObject);
    procedure BtnArchivosClick(Sender: TObject);
    procedure BtnCoprocesadorClick(Sender: TObject);
    procedure BtnVideosClick(Sender: TObject);
    procedure BtnAcercaDeClick(Sender: TObject);
  private
    procedure AbrirASM(const NombreArchivo: string);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormaPrincipal: TFormaPrincipal;

implementation
uses
  Forma_Archivos, Forma_Acerca_De, Forma_Videos,
  Forma_Coprocesador;
{$R *.dfm}

procedure TFormaPrincipal.AbrirASM(const NombreArchivo: string);
var
  RutaCompleta: string;
begin
  RutaCompleta := ExtractFilePath(Application.ExeName) + '..\..\Archivos\' + NombreArchivo;
  if FileExists(RutaCompleta) then
    ShellExecute(Application.Handle, 'open', PChar(RutaCompleta), nil, nil, SW_SHOWNORMAL)
  else
    ShowMessage('No se encontró el archivo: ' + NombreArchivo);
end;

procedure TFormaPrincipal.BtnAcercaDeClick(Sender: TObject);
begin
  FormaAcercaDe.ShowModal;
end;

procedure TFormaPrincipal.BtnArchivosClick(Sender: TObject);
begin
  FormaArchivos.ShowModal;
end;

procedure TFormaPrincipal.BtnCoprocesadorClick(Sender: TObject);
begin
  Form1.ShowModal;
end;

procedure TFormaPrincipal.BtnLCDClick(Sender: TObject);
begin
  AbrirASM('LCD Display (KV_Sentinel).asm');
end;

procedure TFormaPrincipal.BtnLoginClick(Sender: TObject);
begin
   AbrirASM('Login - Dot Matrix (KV_Sentinel).asm');
end;

procedure TFormaPrincipal.BtnPrinterClick(Sender: TObject);
begin
  AbrirASM('Printer (KV_Sentinel).asm');
end;

procedure TFormaPrincipal.BtnSalirClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFormaPrincipal.BtnTermometroClick(Sender: TObject);
begin
  AbrirASM('Thermometer (KV_Sentinel).asm');
end;

procedure TFormaPrincipal.BtnVideosClick(Sender: TObject);
begin
  FormaVideos.ShowModal;
end;

end.
