unit ufrmPlacas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmPadraoMan, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  dxSkinsCore, dxSkinOffice2010Blue, cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, frxExportText, frxExportRTF, frxExportCSV, frxClass, frxExportPDF, frxDBSet, Vcl.DBActns,
  System.Actions, Vcl.ActnList, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit, Vcl.ComCtrls, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls,
  cxCheckBox;

type
  TfrmPlacas = class(TfrmPadraoMan)
    TPadraoidplaca: TFDAutoIncField;
    TPadraotipocobranca: TStringField;
    TPadraomarcamodelo: TStringField;
    TPadraocor: TStringField;
    TPadraoidmensalistas: TIntegerField;
    TPadraoidtipoveiculo: TIntegerField;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label5: TLabel;
    DSTipoCob: TDataSource;
    TipoCob: TFDQuery;
    TipoCobtipocobranca: TStringField;
    TipoCobdescricao: TStringField;
    Label6: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    DSTipoVeiculo: TDataSource;
    TipoVeiculo: TFDQuery;
    TipoVeiculoidtipoveiculo: TFDAutoIncField;
    TipoVeiculotipoveiculo: TStringField;
    TipoVeiculodescricao: TStringField;
    Label7: TLabel;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    DSMensalista: TDataSource;
    Mensalista: TFDQuery;
    Mensalistaidmensalistas: TFDAutoIncField;
    Mensalistanome: TStringField;
    Mensalistatelefone: TStringField;
    Mensalistatag: TStringField;
    Mensalistatipomensalista: TStringField;
    Mensalistadatacadastro: TDateField;
    Mensalistadiacobranca: TIntegerField;
    Mensalistadatadesistencia: TDateField;
    TPadraocobranca: TStringField;
    TPadraotipoveiculo: TStringField;
    TPadraonomemensalista: TStringField;
    cxGrid1DBTableView1idplaca: TcxGridDBColumn;
    cxGrid1DBTableView1placa: TcxGridDBColumn;
    cxGrid1DBTableView1marcamodelo: TcxGridDBColumn;
    cxGrid1DBTableView1cor: TcxGridDBColumn;
    cxGrid1DBTableView1cobranca: TcxGridDBColumn;
    cxGrid1DBTableView1tipoveiculo: TcxGridDBColumn;
    cxGrid1DBTableView1nomemensalista: TcxGridDBColumn;
    Button1: TButton;
    TPadraoplaca: TStringField;
    cxDBMaskEdit1: TcxDBMaskEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    TPadraonaocobra: TStringField;
    cxGrid1DBTableView1naocobra: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoBeforePost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
    procedure cxDBLookupComboBox3Exit(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPlacas: TfrmPlacas;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmPlacas.Button1Click(Sender: TObject);
begin
  inherited;
  if TPadrao.State in [dsEdit,dsInsert] then begin
     TPadraoidmensalistas.AsInteger := 0;
     TPadraotipocobranca.Value := 'R';
  end;
end;

procedure TfrmPlacas.cxDBLookupComboBox3Exit(Sender: TObject);
begin
  inherited;
  if TPadrao.State in [dsEdit,dsInsert] then
     if TPadraotipocobranca.Value <> 'M' then TPadraoidmensalistas.AsInteger := 0;
end;

procedure TfrmPlacas.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  cxDBCheckBox1.Enabled := (UsuarioSistema = 'Administrador');
end;

procedure TfrmPlacas.FormCreate(Sender: TObject);
begin
  inherited;
  TipoCob.Open;
  TipoVeiculo.Open;
  Mensalista.Open;
  TPadrao.UpdateOptions.ReadOnly := (UsuarioSistema <> 'Administrador');
end;

procedure TfrmPlacas.TPadraoBeforePost(DataSet: TDataSet);
begin
  inherited;
  if ((TPadraotipocobranca.Value = 'M') and (TPadraoidmensalistas.AsInteger = 0)) then begin
     ShowMessage( 'Gravação não permitida !!! Mensalista não pode estar em branco!' );
     Abort;
  end;
  if TPadraoidmensalistas.AsInteger > 0 then TPadraotipocobranca.Value := 'M';
  if TPadraotipocobranca.Value <> 'M' then TPadraoidmensalistas.AsInteger := 0;

end;

procedure TfrmPlacas.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  cxDBMaskEdit1.SetFocus;
end;

end.
