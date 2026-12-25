uses

  System.SysUtils,
  System.IOUtils,
  System.Generics.Collections;

  function CodigoValido(const Codigo: string): Boolean;
  begin
  Result := (Codigo <> '') and (Trim(Codigo) = Codigo);
  end;

var
  Caminho: string;
  Linhas: TArray<string>;
  Linha: string;
  Partes: TArray<string>;
  Codigo: string;

  Contagem: TDictionary<string, Integer>;
  Chaves: TList<string>;
  Quantidade: Integer;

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
    Contagem := TDictionary<string, Integer>.Create;
    Chaves := TList<string>.Create;
try
  for Linha in Linhas do
  begin
    if Trim(Linha) = '' then
      Continue;

    Partes := Linha.Split(['|']);

    if (Length(Partes) < 3) or not CodigoValido(Partes[1]) then
    begin
      Writeln('Linha invalida: ', Linha);
      Continue;
    end;

    Codigo := Partes[1];

    if Contagem.TryGetValue(Codigo, Quantidade) then
      Contagem[Codigo] := Quantidade + 1
    else
    begin
      Contagem.Add(Codigo, 1);
      Chaves.Add(Codigo);
    end;
  end;

  for Codigo in Chaves do
    Writeln(Codigo, ': ', Contagem[Codigo]);

  Writeln('Total de linhas lidas: ', Length(Linhas));
finally
  Chaves.Free;
  Contagem.Free;
end;

Readln;

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
