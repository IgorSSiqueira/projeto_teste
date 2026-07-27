unit Projeto_teste;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UnitClasses, System.Generics.Collections;

type
  TfPrincipal = class(TForm)
  private
    { Private declarations }
    procedure InserirDadosBD(const asql: string);
    procedure ExecutarSql(const ACliente: TCustomer; const ACarro: TCarModel; const AVendas: TSale);
  public
    { Public declarations }
    procedure InserirCincoClientes;
    procedure InserirCincoCarros;
    procedure InserirVendasNovosClientes;
  end;

var
  fPrincipal: TfPrincipal;

implementation

{$R *.dfm}

{ TfPrincipal }

procedure TfPrincipal.InserirDadosBD(const asql: string);
begin
  // Método fictício para inserção de dados no banco
end;

procedure TfPrincipal.ExecutarSql(const ACliente: TCustomer; const ACarro: TCarModel; const AVendas: TSale);
begin
  // Método fictício para carregar as informações do banco de dados e adicionar nas classes criadas
end;

procedure TfPrincipal.InserirCincoClientes;
var
  i, j: integer;
  sql: string;
  nomes: array[0..4] of string;
  cpfAleatorio: string;
begin
  nomes[0] := 'Carlos';
  nomes[1] := 'Ana';
  nomes[2] := 'Marcos';
  nomes[3] := 'Beatriz';
  nomes[4] := 'Lucas';

  randomize;

  for i := 0 to 4 do
  begin
    cpfAleatorio := '';
    for j := 1 to 11 do
      cpfAleatorio := cpfAleatorio + IntToStr(random(10));

    sql := format('insert into customers (id, name, cpf) values (%d, ''%s'', ''%s'');',
      [i + 1, nomes[i], cpfAleatorio]);

    InserirDadosBD(sql);
  end;
end;

procedure TfPrincipal.InserirCincoCarros;
var
  i: integer;
  sql: string;
  modelos: array[0..4] of string;
  anos: array[0..4] of integer;
begin
  modelos[0] := 'Marea';
  modelos[1] := 'Uno';
  modelos[2] := 'Civic';
  modelos[3] := 'Corolla';
  modelos[4] := 'Gol';

  anos[0] := 2021;
  anos[1] := 2020;
  anos[2] := 2021;
  anos[3] := 2022;
  anos[4] := 2019;

  for i := 0 to 4 do
  begin
    sql := format('insert into car_models (id, model_name, launch_year) values (%d, ''%s'', %d);',
      [i + 1, modelos[i], anos[i]]);

    InserirDadosBD(sql);
  end;
end;

procedure TfPrincipal.InserirVendasNovosClientes;
var
  i: integer;
  sql: string;
  cliente: TCustomer;
  carro: TCarModel;
  venda: TSale;
  clientes: TList<TCustomer>;
  carros: TList<TCarModel>;
begin
  clientes := TList<TCustomer>.Create;
  carros := TList<TCarModel>.Create;
  try
    for i := 0 to 4 do
    begin
      cliente := TCustomer.Create;
      carro := TCarModel.Create;
      venda := TSale.Create;

      ExecutarSql(cliente, carro, venda);

      clientes.Add(cliente);
      carros.Add(carro);
    end;

    for i := 0 to 4 do
    begin
      sql := format('insert into sales (id, customer_id, car_id, sale_date) values (%d, %d, %d, ''%s'');',
        [i + 1, clientes[i].ID, carros[i].ID, now]);

      InserirDadosBD(sql);
    end;
  finally
    carros.Free;
    clientes.Free;
  end;
end;

end.
