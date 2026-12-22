uses
  System.SysUtils,
  System.IOUtils;

var
  Caminho: string;
  Linhas: TArray<string>;
  Linha: string;

begin
  try
    if ParamCount < 1 then
    begin
      Writeln('Uso: ValidadorEFD <caminho do arquivo>');
      Readln;
      Exit;
    end;

    Caminho := ParamStr(1);

    if not FileExists(Caminho) then
    begin
      Writeln('Arquivo nao encontrado: ', Caminho);
      Readln;
      Exit;
    end;

    Linhas := TFile.ReadAllLines(Caminho);
    for Linha in Linhas do
      Writeln(Linha);

    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
