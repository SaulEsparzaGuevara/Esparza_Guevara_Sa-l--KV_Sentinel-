unit Forma_Logos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.Imaging.jpeg, Winapi.ShellAPI;

type
  TFormaLogos = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Image3: TImage;
    BtnEntrar: TButton;
    procedure BtnEntrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormaLogos: TFormaLogos;

implementation
uses
  Forma_Principal;
{$R *.dfm}

procedure TFormaLogos.BtnEntrarClick(Sender: TObject);
begin
  FormaPrincipal.Show;

  Self.Hide;
end;

end.
