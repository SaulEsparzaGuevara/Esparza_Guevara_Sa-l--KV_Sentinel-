program ProyectoHibridoKV_Sentinel;

uses
  Vcl.Forms,
  Forma_Logos in 'Forma_Logos.pas' {FormaLogos},
  Forma_Archivos in 'Forma_Archivos.pas' {FormaArchivos},
  Forma_Principal in 'Forma_Principal.pas' {FormaPrincipal},
  Forma_Acerca_De in 'Forma_Acerca_De.pas' {FormaAcercaDe},
  Forma_Videos in 'Forma_Videos.pas' {FormaVideos},
  Forma_Coprocesador in 'Forma_Coprocesador.pas' {Form1},
  Forma_Info_TCritica in 'Forma_Info_TCritica.pas' {FormaInfoTCritica},
  Forma_Probabilidad_Incursion in 'Forma_Probabilidad_Incursion.pas' {FormaProbabilidadIncursion},
  Forma_Bateria_Restante in 'Forma_Bateria_Restante.pas' {FormaBateriaRestante},
  Forma_Triangulacion_Intercepcion in 'Forma_Triangulacion_Intercepcion.pas' {FormaTriangulacionIntercepcion},
  Forma_Info_Opciones in 'Forma_Info_Opciones.pas' {FormaInfoOpciones};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormaLogos, FormaLogos);
  Application.CreateForm(TFormaArchivos, FormaArchivos);
  Application.CreateForm(TFormaPrincipal, FormaPrincipal);
  Application.CreateForm(TFormaAcercaDe, FormaAcercaDe);
  Application.CreateForm(TFormaVideos, FormaVideos);
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TFormaInfoTCritica, FormaInfoTCritica);
  Application.CreateForm(TFormaProbabilidadIncursion, FormaProbabilidadIncursion);
  Application.CreateForm(TFormaBateriaRestante, FormaBateriaRestante);
  Application.CreateForm(TFormaTriangulacionIntercepcion, FormaTriangulacionIntercepcion);
  Application.CreateForm(TFormaInfoOpciones, FormaInfoOpciones);
  Application.Run;
end.
