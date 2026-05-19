unit Forma_Videos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls, Winapi.ShellAPI;

type
  TFormaVideos = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    BtnEntrevista: TButton;
    BtnRegresar: TButton;
    BtnTrailer: TButton;
    Image4: TImage;
    Image5: TImage;
    procedure BtnEntrevistaClick(Sender: TObject);
    procedure BtnTrailerClick(Sender: TObject);
    procedure BtnRegresarClick(Sender: TObject);
  private
    procedure ReproducirVideo(const NombreArchivo: string);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormaVideos: TFormaVideos;

implementation
uses
  Forma_Acerca_De;

{$R *.dfm}

procedure TFormaVideos.ReproducirVideo(const NombreArchivo: string);
var
  Ruta: string;
begin
  Ruta := ExtractFilePath(Application.ExeName) + '..\..\Videos\' + NombreArchivo;
  if FileExists(Ruta) then
    ShellExecute(Application.Handle, 'open', PChar(Ruta), nil, nil, SW_SHOWNORMAL)
  else
    ShowMessage('No se encontró el video: ' + NombreArchivo);
end;

procedure TFormaVideos.BtnEntrevistaClick(Sender: TObject);
begin
  ReproducirVideo('Esparza_Guevara_Saúl (Entrevista).mp4');
end;

procedure TFormaVideos.BtnRegresarClick(Sender: TObject);
begin
  Close;
end;

procedure TFormaVideos.BtnTrailerClick(Sender: TObject);
begin
  ReproducirVideo('Trailer_KV_Sentinel.mp4');
end;

end.
