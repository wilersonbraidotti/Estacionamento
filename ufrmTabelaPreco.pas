unit ufrmTabelaPreco;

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
  cxCurrencyEdit;

type
  TfrmTabelaPreco = class(TfrmPadraoMan)
    TPadraoidtabelapreco: TFDAutoIncField;
    TPadraotipocobranca: TStringField;
    TPadraohorai: TIntegerField;
    TPadraohoraf: TIntegerField;
    TPadraovalor: TBCDField;
    TPadraoadicional: TBCDField;
    TPadraotolerancia: TIntegerField;
    cxGrid1DBTableView1idtabelapreco: TcxGridDBColumn;
    cxGrid1DBTableView1horai: TcxGridDBColumn;
    cxGrid1DBTableView1horaf: TcxGridDBColumn;
    cxGrid1DBTableView1valor: TcxGridDBColumn;
    cxGrid1DBTableView1adicional: TcxGridDBColumn;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    DSTipoCob: TDataSource;
    TipoCob: TFDQuery;
    TipoCobtipocobranca: TStringField;
    TipoCobdescricao: TStringField;
    Label5: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label4: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label6: TLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label7: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    TPadraodescrcobranca: TStringField;
    cxGrid1DBTableView1descrcobranca: TcxGridDBColumn;
    DSTipoVeiculo: TDataSource;
    TipoVeiculo: TFDQuery;
    Label8: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    TipoVeiculotipomensalista: TStringField;
    TipoVeiculodescricao: TStringField;
    TPadraotipomensalista: TStringField;
    TPadraodesctipoveiculo: TStringField;
    cxGrid1DBTableView1desctipoveiculo: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTabelaPreco: TfrmTabelaPreco;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmTabelaPreco.FormCreate(Sender: TObject);
begin
  inherited;
  TipoCob.Open;
  TipoVeiculo.Open;
end;

procedure TfrmTabelaPreco.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadraoTipoCobranca.Value := 'R';
  TPadraohorai.Value := 0;
  TPadraohoraf.Value := 24;
  TPadraoValor.Value := 0;
  TPadraoAdicional.Value := 0;
  TPadraoTolerancia.Value := frmEstacionamento.EmpresaTolerancia.AsInteger;
  TPadraotipomensalista.Value := 'A';
  TPadraotolerancia.Value := 5;
end;

end.
