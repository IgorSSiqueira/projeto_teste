unit UnitClasses;

interface

type
  TCustomer = class
  private
    FID: Integer;
    FName: string;
    FCPF: string;
  public
    property ID: Integer read FID write FID;
    property Name: string read FName write FName;
    property CPF: string read FCPF write FCPF;
  end;

  TCarModel = class
  private
    FID: Integer;
    FModelName: string;
    FLaunchYear: Integer;
  public
    property ID: Integer read FID write FID;
    property ModelName: string read FModelName write FModelName;
    property LaunchYear: Integer read FLaunchYear write FLaunchYear;
  end;

  TSale = class
  private
    FID: Integer;
    FCustomerID: Integer;
    FCarID: Integer;
    FSaleDate: TDateTime;
  public
    property ID: Integer read FID write FID;
    property CustomerID: Integer read FCustomerID write FCustomerID;
    property CarID: Integer read FCarID write FCarID;
    property SaleDate: TDateTime read FSaleDate write FSaleDate;
  end;

implementation

end.
