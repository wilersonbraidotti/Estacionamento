unit ufrmMovimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinOffice2010Blue, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxMaskEdit,
  Vcl.StdCtrls, Vcl.ExtCtrls, frxExportText, frxExportRTF, frxExportCSV, frxClass, frxExportPDF, frxDBSet, Vcl.DBActns,
  System.Actions, Vcl.ActnList, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit, Vcl.ComCtrls, Vcl.Menus, cxButtons, cxCurrencyEdit,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid, DateUtils,
  dxCore, cxDateUtils, cxCalendar, ShellAPI, cxCheckBox;

type
  TfrmMovimento = class(TfrmPadrao)
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    Panel1: TPanel;
    Label1: TLabel;
    Placa: TcxMaskEdit;
    cxButton12: TcxButton;
    EmitirRecibo: TcxButton;
    Button1: TButton;
    TabSheet4: TTabSheet;
    Timer1: TTimer;
    Label2: TLabel;
    PanelData: TPanel;
    Label3: TLabel;
    PanelHora: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Edit2: TEdit;
    Label6: TLabel;
    Edit3: TEdit;
    DSTipoCob: TDataSource;
    TipoCob: TFDQuery;
    TipoCobtipocobranca: TStringField;
    TipoCobdescricao: TStringField;
    TipoVeiculo: TFDQuery;
    TipoVeiculoidtipoveiculo: TFDAutoIncField;
    TipoVeiculotipoveiculo: TStringField;
    TipoVeiculodescricao: TStringField;
    DSTipoVeiculo: TDataSource;
    Label7: TLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    Label8: TLabel;
    cxLookupComboBox2: TcxLookupComboBox;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    Label9: TLabel;
    DataEntrada: TPanel;
    Label10: TLabel;
    HoraEntrada: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    Edit5: TEdit;
    Label13: TLabel;
    Edit6: TEdit;
    Label14: TLabel;
    cxLookupComboBox3: TcxLookupComboBox;
    Label15: TLabel;
    cxLookupComboBox4: TcxLookupComboBox;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    Label16: TLabel;
    DataSaida: TPanel;
    Label17: TLabel;
    HoraSaida: TPanel;
    DSTipoPagto: TDataSource;
    TipoPagto: TFDQuery;
    TipoPagtoidtipopagto: TFDAutoIncField;
    TipoPagtodescricao: TStringField;
    Label18: TLabel;
    cxLookupComboBox5: TcxLookupComboBox;
    Label19: TLabel;
    cxCurrencyEdit1: TcxCurrencyEdit;
    Label20: TLabel;
    PanelTolerancia: TPanel;
    Label21: TLabel;
    PanelPermanencia: TPanel;
    TabSheet5: TTabSheet;
    Placas: TFDQuery;
    DSPlacas: TDataSource;
    Placasidplaca: TFDAutoIncField;
    Placastipocobranca: TStringField;
    Placasmarcamodelo: TStringField;
    Placascor: TStringField;
    Placasidmensalistas: TIntegerField;
    Placasidtipoveiculo: TIntegerField;
    Label22: TLabel;
    Edit7: TEdit;
    DSMensalistas: TDataSource;
    Mensalistas: TFDQuery;
    Mensalistasidmensalistas: TFDAutoIncField;
    Mensalistasnome: TStringField;
    Mensalistastelefone: TStringField;
    Mensalistastag: TStringField;
    Mensalistastipomensalista: TStringField;
    Mensalistasdatacadastro: TDateField;
    Mensalistasdiacobranca: TIntegerField;
    Mensalistasdatadesistencia: TDateField;
    DSMovimento: TDataSource;
    Movimento: TFDQuery;
    Movimentoidmovimento: TFDAutoIncField;
    Movimentoidplaca: TIntegerField;
    Movimentoentrada: TDateTimeField;
    Movimentosaida: TDateTimeField;
    Movimentomarcamodelo: TStringField;
    Movimentocor: TStringField;
    Movimentoidtipoveiculo: TIntegerField;
    Movimentotipocobranca: TStringField;
    Movimentoidtipopagto: TIntegerField;
    Movimentovalorcobrado: TBCDField;
    Movimentotolerancia: TIntegerField;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1idmovimento: TcxGridDBColumn;
    cxGrid1DBTableView1placa: TcxGridDBColumn;
    cxGrid1DBTableView1entrada: TcxGridDBColumn;
    cxGrid1DBTableView1saida: TcxGridDBColumn;
    cxGrid1DBTableView1marcamodelo: TcxGridDBColumn;
    cxGrid1DBTableView1cor: TcxGridDBColumn;
    cxGrid1DBTableView1idtipoveiculo: TcxGridDBColumn;
    cxGrid1DBTableView1tipocobranca: TcxGridDBColumn;
    cxGrid1DBTableView1idtipopagto: TcxGridDBColumn;
    cxGrid1DBTableView1valorcobrado: TcxGridDBColumn;
    cxGrid1DBTableView1tolerancia: TcxGridDBColumn;
    DSConsultaMovE: TDataSource;
    ConsultaMovE: TFDQuery;
    Label23: TLabel;
    Edit8: TEdit;
    Panel2: TPanel;
    Label24: TLabel;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    cxButton5: TcxButton;
    cxButton6: TcxButton;
    Movimentoidmensalistas: TIntegerField;
    Movimentonomemensalista: TStringField;
    cxGrid1DBTableView1nomemensalista: TcxGridDBColumn;
    Movimentopermanencia: TStringField;
    cxGrid1DBTableView1permanencia: TcxGridDBColumn;
    DSMovimentoM: TDataSource;
    MovimentoM: TFDQuery;
    FDAutoIncField1: TFDAutoIncField;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    StringField2: TStringField;
    StringField3: TStringField;
    IntegerField2: TIntegerField;
    StringField4: TStringField;
    IntegerField3: TIntegerField;
    BCDField1: TBCDField;
    StringField5: TStringField;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    StringField6: TStringField;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView2idmensalistas: TcxGridDBColumn;
    cxGridDBTableView2nome: TcxGridDBColumn;
    cxGridDBTableView2telefone: TcxGridDBColumn;
    cxGridDBTableView2tag: TcxGridDBColumn;
    cxGridDBTableView2tipomensalista: TcxGridDBColumn;
    cxGridDBTableView2datacadastro: TcxGridDBColumn;
    cxGridDBTableView2diacobranca: TcxGridDBColumn;
    cxGridDBTableView2datadesistencia: TcxGridDBColumn;
    DSTipoMensalista: TDataSource;
    TipoMensalista: TFDQuery;
    TipoMensalistatipomensalista: TStringField;
    TipoMensalistadescricao: TStringField;
    Veiculos: TFDQuery;
    Veiculosmarcamodelo: TStringField;
    Veiculoscor: TStringField;
    Veiculostipoveiculo: TStringField;
    DSVeiculos: TDataSource;
    cxGrid3: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBTableView2placa: TcxGridDBColumn;
    cxGridDBTableView2marcamodelo: TcxGridDBColumn;
    cxGridDBTableView2cor: TcxGridDBColumn;
    cxGridDBTableView2tipoveiculo: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGrid4: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    DSPagtoMensalista: TDataSource;
    PagtoMensalista: TFDQuery;
    PagtoMensalistaidpagtomensalista: TFDAutoIncField;
    PagtoMensalistaidmensalistas: TIntegerField;
    PagtoMensalistaidtipopagto: TIntegerField;
    PagtoMensalistadatapagto: TDateField;
    PagtoMensalistavalorpago: TBCDField;
    Panel6: TPanel;
    cxGrid5: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxGridDBTableView5idtipopagto: TcxGridDBColumn;
    cxGridDBTableView5datapagto: TcxGridDBColumn;
    cxGridDBTableView5valorpago: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    PanelPagto: TPanel;
    Panel7: TPanel;
    cxButton7: TcxButton;
    cxButton8: TcxButton;
    cxButton9: TcxButton;
    cxButton10: TcxButton;
    cxButton11: TcxButton;
    Label25: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label26: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label27: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    DSTabelaPreco: TDataSource;
    TabelaPreco: TFDQuery;
    TabelaPrecoidtabelapreco: TFDAutoIncField;
    TabelaPrecotipocobranca: TStringField;
    TabelaPrecohorai: TIntegerField;
    TabelaPrecohoraf: TIntegerField;
    TabelaPrecovalor: TBCDField;
    TabelaPrecoadicional: TBCDField;
    TabelaPrecotolerancia: TIntegerField;
    TabelaPrecotipomensalista: TStringField;
    PagtoMensalistaobs: TStringField;
    Label28: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxGridDBTableView5obs: TcxGridDBColumn;
    Panel8: TPanel;
    Label29: TLabel;
    cxDateEdit3: TcxDateEdit;
    cxDateEdit4: TcxDateEdit;
    cxButton13: TcxButton;
    cxButton14: TcxButton;
    cxGrid6: TcxGrid;
    cxGridDBTableView7: TcxGridDBTableView;
    cxGridLevel7: TcxGridLevel;
    DSFinanceiro: TDataSource;
    Financeiro: TFDQuery;
    Financeirodesctipocobranca: TStringField;
    Financeirodescpagto: TStringField;
    Financeirodescveiculo: TStringField;
    Financeirototal: TFMTBCDField;
    cxGrid7: TcxGrid;
    cxGridDBTableView6: TcxGridDBTableView;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    Label30: TLabel;
    SomaMensalista: TFDQuery;
    DSSomaMensalista: TDataSource;
    SomaMensalistadescpagto: TStringField;
    SomaMensalistavalor: TFMTBCDField;
    cxGridDBTableView7descpagto: TcxGridDBColumn;
    cxGridDBTableView7valor: TcxGridDBColumn;
    cxButton15: TcxButton;
    RadioGroup1: TRadioGroup;
    TabSheet6: TTabSheet;
    Label32: TLabel;
    cxLookupComboBox6: TcxLookupComboBox;
    Label33: TLabel;
    cxDateEdit5: TcxDateEdit;
    Label34: TLabel;
    cxDateEdit6: TcxDateEdit;
    Label35: TLabel;
    cxLookupComboBox7: TcxLookupComboBox;
    Label31: TLabel;
    Button2: TButton;
    Label36: TLabel;
    cxCurrencyEdit2: TcxCurrencyEdit;
    Label37: TLabel;
    PanelPerm: TPanel;
    Label38: TLabel;
    PanelTol: TPanel;
    cxButton16: TcxButton;
    Movimentodescrtipoveiculo: TStringField;
    Movimentodescrtipocobranca: TStringField;
    Movimentodescrtipopagto: TStringField;
    Edit1: TcxMaskEdit;
    Edit4: TcxMaskEdit;
    Movimentoplaca: TStringField;
    Placasplaca: TStringField;
    Veiculosplaca: TStringField;
    bExcluir: TcxButton;
    bAlterar: TcxButton;
    PanelAltera: TPanel;
    cxButton17: TcxButton;
    cxButton18: TcxButton;
    Label41: TLabel;
    cxCurrencyEdit3: TcxCurrencyEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    Label39: TLabel;
    cxDBDateEdit3: TcxDBDateEdit;
    Label40: TLabel;
    Button3: TButton;
    Label42: TLabel;
    Panel9: TPanel;
    cxButton19: TcxButton;
    ConsultaMovEidmovimento: TFDAutoIncField;
    ConsultaMovEidplaca: TIntegerField;
    ConsultaMovEplaca: TStringField;
    ConsultaMovEentrada: TDateTimeField;
    ConsultaMovEsaida: TDateTimeField;
    ConsultaMovEmarcamodelo: TStringField;
    ConsultaMovEcor: TStringField;
    ConsultaMovEidtipoveiculo: TIntegerField;
    ConsultaMovEtipocobranca: TStringField;
    ConsultaMovEidtipopagto: TIntegerField;
    ConsultaMovEvalorcobrado: TBCDField;
    ConsultaMovEpermanencia: TStringField;
    ConsultaMovEtolerancia: TIntegerField;
    ConsultaMovEidmensalistas: TIntegerField;
    Movimentotipoentrada: TStringField;
    cxGrid1DBTableView1tipoentrada: TcxGridDBColumn;
    RadioGroup2: TRadioGroup;
    ConsultaMovEtipoentrada: TStringField;
    TabSheet7: TTabSheet;
    Panel10: TPanel;
    cxButton20: TcxButton;
    Label43: TLabel;
    cxMaskEdit1: TcxMaskEdit;
    cxGrid8: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    DSCaptura: TDataSource;
    Captura: TFDQuery;
    Capturaidcoleta: TFDAutoIncField;
    Capturadatahora: TDateTimeField;
    Capturacordaplaca: TStringField;
    Capturaplaca: TStringField;
    Capturatipoveiculo: TStringField;
    Capturamodelo: TIntegerField;
    Capturacor: TStringField;
    Capturamarca: TIntegerField;
    Capturastatus: TStringField;
    Capturaidmovimento: TFDAutoIncField;
    cxGridDBTableView1datahora: TcxGridDBColumn;
    cxGridDBTableView1cordaplaca: TcxGridDBColumn;
    cxGridDBTableView1placa: TcxGridDBColumn;
    cxGridDBTableView1tipoveiculo: TcxGridDBColumn;
    cxGridDBTableView1modelo: TcxGridDBColumn;
    cxGridDBTableView1cor: TcxGridDBColumn;
    cxGridDBTableView1marca: TcxGridDBColumn;
    cxGridDBTableView1status: TcxGridDBColumn;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    AtualizaStatusCaptura: TFDQuery;
    Placasnaocobra: TStringField;
    TabSheet8: TTabSheet;
    PlacasNovas: TFDQuery;
    DSPlacasNovas: TDataSource;
    PlacasNovasidcoleta: TFDAutoIncField;
    PlacasNovasdatahora: TDateTimeField;
    PlacasNovascordaplaca: TStringField;
    PlacasNovasplaca: TStringField;
    PlacasNovastipoveiculo: TStringField;
    PlacasNovasmodelo: TIntegerField;
    PlacasNovascor: TStringField;
    PlacasNovasmarca: TIntegerField;
    PlacasNovasstatus: TStringField;
    PlacasNovasidmovimento: TFDAutoIncField;
    cxGrid9: TcxGrid;
    cxGridDBTableView8: TcxGridDBTableView;
    cxGrid1DBTableView1datahora: TcxGridDBColumn;
    cxGrid1DBTableView1cordaplaca: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGrid1DBTableView1tipoveiculo: TcxGridDBColumn;
    cxGrid1DBTableView1modelo: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGrid1DBTableView1marca: TcxGridDBColumn;
    cxGrid1DBTableView1status: TcxGridDBColumn;
    cxGridLevel8: TcxGridLevel;
    Panel11: TPanel;
    Label48: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label49: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label50: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    cxButton21: TcxButton;
    cxButton22: TcxButton;
    cxButton23: TcxButton;
    cxButton24: TcxButton;
    DSBuscaPlaca: TDataSource;
    BuscaPlaca: TFDQuery;
    cxDBCheckBox1: TcxDBCheckBox;
    BuscaPlacaidplaca: TFDAutoIncField;
    BuscaPlacaplaca: TStringField;
    BuscaPlacatipocobranca: TStringField;
    BuscaPlacamarcamodelo: TStringField;
    BuscaPlacacor: TStringField;
    BuscaPlacaidmensalistas: TIntegerField;
    BuscaPlacaidtipoveiculo: TIntegerField;
    BuscaPlacanaocobra: TStringField;
    TipoVeiculo2: TFDQuery;
    DSTipoVeiculo2: TDataSource;
    TipoVeiculo2idtipoveiculo: TFDAutoIncField;
    TipoVeiculo2tipoveiculo: TStringField;
    TipoVeiculo2descricao: TStringField;
    cxButton25: TcxButton;
    Label51: TLabel;
    Apagamovimento: TFDQuery;
    FDAutoIncField2: TFDAutoIncField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    StringField10: TStringField;
    IntegerField6: TIntegerField;
    IntegerField7: TIntegerField;
    StringField11: TStringField;
    cxButton26: TcxButton;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Label52: TLabel;
    procedure cxButton12Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure Edit4Exit(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton6Click(Sender: TObject);
    procedure DSMovimentoMDataChange(Sender: TObject; Field: TField);
    procedure DSPagtoMensalistaDataChange(Sender: TObject; Field: TField);
    procedure cxButton7Click(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
    procedure cxButton10Click(Sender: TObject);
    procedure cxButton8Click(Sender: TObject);
    procedure cxButton9Click(Sender: TObject);
    procedure PagtoMensalistaNewRecord(DataSet: TDataSet);
    procedure DSPagtoMensalistaStateChange(Sender: TObject);
    procedure cxButton13Click(Sender: TObject);
    procedure cxButton14Click(Sender: TObject);
    procedure Imprime(Texto: String);
    procedure IrparaL(n: Integer; Texto: String);
    procedure EmitirReciboClick(Sender: TObject);
    procedure cxDateEdit5Exit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure cxButton16Click(Sender: TObject);
    procedure PlacaEnter(Sender: TObject);
    procedure bExcluirClick(Sender: TObject);
    procedure cxButton18Click(Sender: TObject);
    procedure cxButton17Click(Sender: TObject);
    procedure bAlterarClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure cxDBDateEdit3Exit(Sender: TObject);
    procedure cxDBDateEdit2Exit(Sender: TObject);
    procedure cxButton19Click(Sender: TObject);
    procedure cxLookupComboBox3Exit(Sender: TObject);
    procedure cxLookupComboBox1Exit(Sender: TObject);
    procedure cxButton20Click(Sender: TObject);
    procedure cxButton24Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure DSPlacasNovasDataChange(Sender: TObject; Field: TField);
    procedure cxButton21Click(Sender: TObject);
    procedure cxButton22Click(Sender: TObject);
    procedure DSBuscaPlacaDataChange(Sender: TObject; Field: TField);
    procedure cxButton23Click(Sender: TObject);
    procedure cxButton25Click(Sender: TObject);
    procedure cxButton26Click(Sender: TObject);
    procedure Image3DblClick(Sender: TObject);
    procedure Image1DblClick(Sender: TObject);
    procedure Image2DblClick(Sender: TObject);
    procedure Image4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMovimento: TfrmMovimento;
  novaplaca: String;
  saidalida: String;
  Arquivo : TextFile;
  Linha: Integer;
  nTotalHoras, nTotalHorasTimer: Real;

implementation

{$R *.dfm}

uses uprincipal;

function Replicate( RepChar: Char; iTimes: LongInt ): String;
begin
  Result := StringOfChar( RepChar, iTimes + 1 );
  SetLength(Result, iTimes);
end;

function Space( iSize: LongInt ) : String;
begin
  Result := Replicate(#32, iSize);
end;

function Substr( sStr: String; iStart, iCount: LongInt) : String;
begin
  Result := '';
  {  Is the starting position past the end of the string?  If so,
     handle the same way as Clipper - return a null string  }
  if (iStart > Length(sStr)) then
    exit;

  { If zero iCount passed, they want the rest of string from iStart.  If
    a negative number is passed, we'll default to zero. }
  if (iCount < 1) then
    iCount := Length(sStr);

  Result := Copy( sStr, iStart, iCount );
end;

function PadR(sString: String; iWidth: LongInt; sChar: String): String;
var
  sReturn : String;
begin
  { Default to space char to fill with }
  if (sChar = '') or (sChar = #0) then
    sChar := #32;

  if iWidth < 1 then
    iWidth := 80;            { Same default as Clipper }

  if (iWidth <= Length(sString)) then
  begin
    Result := SubStr(sString, 1, iWidth);
    exit;
  end;

  sReturn := sString;
  while Length(sReturn) < iWidth do
    Insert( sChar, sReturn, Length(sReturn) + 1);
  Result := sReturn;
end;

function PadL( sString: String; iWidth: LongInt; sChar : String): String;
var
  sReturn : String;          { scratch variable to build return string }
begin
  { minimal error handling here }
  if (sChar = '') or (sChar = #0) then
    sChar := #32;

  if (iWidth < 1) then
    iWidth := 80;         { same default as Clipper }

  if (iWidth <= Length(sString)) then   { Truncate - like Clipper }
  begin
    Result := SubStr(sString, 1, iWidth);
    exit;
  end;

  sReturn := sString;
  while Length(sReturn) < iWidth do
    sReturn := sChar + sReturn;
  Result := sReturn;
end;

procedure TfrmMovimento.IrparaL(n: Integer; Texto: String);
begin
   while( Linha < n-1 ) do begin
      WriteLn(Arquivo, '' );
      Linha := Linha + 1;
   end;
   WriteLn(Arquivo, Texto );
   Linha := Linha + 1;
end;

procedure TfrmMovimento.Image1DblClick(Sender: TObject);
Var cArquivo: String;
begin
  inherited;
  cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + PlacasNovasPlaca.AsString + '.jpg';
  ShellExecute(Handle, 'open', 'mspaint.exe', PChar(cArquivo), nil, SW_SHOWNORMAL);
end;

procedure TfrmMovimento.Image2DblClick(Sender: TObject);
Var cArquivo: String;
begin
  inherited;
  cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + StringReplace(Edit4.Text, '-', '', [rfReplaceAll, rfIgnoreCase]) + '.jpg';
  ShellExecute(Handle, 'open', 'mspaint.exe', PChar(cArquivo), nil, SW_SHOWNORMAL);
end;

procedure TfrmMovimento.Image3DblClick(Sender: TObject);
Var cArquivo: String;
begin
  inherited;
  cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + StringReplace(Edit1.Text, '-', '', [rfReplaceAll, rfIgnoreCase]) + '.jpg';
  ShellExecute(Handle, 'open', 'mspaint.exe', PChar(cArquivo), nil, SW_SHOWNORMAL);
end;

procedure TfrmMovimento.Image4Click(Sender: TObject);
var cArquivo: String;
begin
  inherited;
  cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + cxMaskedit1.Text + '.jpg';
  ShellExecute(Handle, 'open', 'mspaint.exe', PChar(cArquivo), nil, SW_SHOWNORMAL);
end;

procedure TfrmMovimento.Imprime( Texto: String);
begin
   WriteLn(Arquivo, Texto );
   Linha := Linha + 1;
end;

procedure TfrmMovimento.Button1Click(Sender: TObject);
begin
  inherited;
  Placas.ParamByName('cplacas').AsString := Placa.Text;
  Placas.Refresh;
{  if Placas.RecordCount = 0 then begin
     ShowMessage( 'Placa não existe !!!' );
     Placa.Clear;
     Placa.SetFocus;
     Abort;
  end;}
  ConsultaMovE.ParamByName('cplaca').AsString := Placa.Text;
  ConsultaMovE.Refresh;
  if (ConsultaMovE.RecordCount = 0) then begin
     PageControl1.ActivePageIndex := 0;
     Edit1.Text := Placa.Text;
     Edit1Exit(Sender);
     Edit2.SetFocus;
     end
  else Begin
     PageControl1.ActivePageIndex := 2;
     Edit4.Text := Placa.Text;
     Edit4Exit(Sender);
     Edit5.SetFocus;
  End;
end;

procedure TfrmMovimento.Button2Click(Sender: TObject);
Var difdias: Double;
    dEntrada: TDateTime;
    dSaida: TDateTime;
    dDifer: TDateTime;
    nMinutos, nHoras, nSegundos, nMSec: Word;
    nTotalMinutos, nTotalHoras: Real;
    nTolerancia: Integer;
begin
  inherited;

      cxCurrencyEdit2.Value := 0;

      TipoCob.Locate('descricao',cxLookupComboBox6.Text, [loPartialKey]);
      TipoMensalista.Locate('descricao',cxLookupComboBox7.Text, [loPartialKey]);

      nTolerancia := 5;

         if TipoCobdescricao.AsString = 'Rotativo' then nTolerancia := frmEstacionamento.Empresatolerancia.AsInteger;
      if TipoCobdescricao.AsString = 'Funcionário' then nTolerancia := frmEstacionamento.Empresatoleranciaf.AsInteger;

//      PanelTol.Caption := IntToStr(nTolerancia) + ' minutos';
//      PanelTol.Refresh;

      DifDias := DaySpan(cxDateEdit6.Date, cxDateEdit5.Date);
      dDifer := cxDateEdit6.Date-cxDateEdit5.Date;
      DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
      PanelPerm.Caption := IntToStr(Trunc(DifDias)) + ' dias ' + FormatDateTime('hh "horas", nn "minutos e " ss " segundos"',dDifer );


      nTotalMinutos := (DifDias * 1440) + (nHoras*24) + nMinutos; //Converte diferença de datas em minutos
      if (nTotalMinutos <= nTolerancia) then begin
         nHoras := 0; DifDias := 0; nMinutos := nTolerancia;
         dDifer := IncMinute(dDifer, nTolerancia);
         DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
         cxCurrencyEdit2.Value := 0;
         end
      else begin
          DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
          if (nMinutos > nTolerancia) then nHoras := nHoras + 1;
          nTotalHoras := (Trunc(DifDias)*24) + nHoras;

          TabelaPreco.ParamByName('tc').Value := TipoCobTipoCobranca.AsString;
          if TipoCobTipoCobranca.AsString = 'M' then
             TabelaPreco.ParamByName('tpm').Value := TipoMensalistatipomensalista.Value
          else
             TabelaPreco.ParamByName('tpm').Value := 'A';
          TabelaPreco.ParamByName('hora').Value := nTotalHoras;
          TabelaPreco.Refresh;
          if TabelaPreco.RecordCount > 0 then begin
             cxCurrencyEdit2.Value := TabelaPrecoValor.Value;
             if TabelaPrecoAdicional.Value > 0 then begin
                cxCurrencyEdit2.Value := cxCurrencyEdit2.Value + (((nTotalHoras-TabelaPrecoHorai.Value)+1)*TabelaPrecoAdicional.Value);
             end;
             Label31.Caption := TabelaPrecoHorai.AsString + ' a ' + TabelaPrecoHoraF.AsString + ' Horas - Valor: ' + FloatToStrF(TabelaPrecoValor.Value, ffCurrency, 8, 2) +
                                ' Adic: ' + FloatToStrF(TabelaPrecoAdicional.Value, ffCurrency, 8, 2) + ' - TT de horas: ' + FloatToStr(nTotalHoras);
             Label31.Repaint;
          end;
      end;
end;

procedure TfrmMovimento.Button3Click(Sender: TObject);
Var difdias: Double;
    dEntrada: TDateTime;
    dSaida: TDateTime;
    dDifer: TDateTime;
    nMinutos, nHoras, nSegundos, nMSec: Word;
    nTotalMinutos, nTotalHoras: Real;
    nTolerancia: Integer;
begin
  inherited;

      DataEntrada.Caption := Copy( Movimento.FieldByName('entrada').AsString, 1, 10);
      HoraEntrada.Caption := Copy( Movimento.FieldByName('entrada').AsString, 12, 10);

      if (Movimento.FieldByName('saida').AsString = '') then begin
         DataSaida.Caption := Copy( DateTimeToStr(Now), 1, 10);
         HoraSaida.Caption := Copy( DateTimeToStr(Now), 12, 10);
         MovimentoSaida.Value := Now;
         end
      else begin
         DataSaida.Caption := Copy( Movimento.FieldByName('saida').AsString, 1, 10);
         HoraSaida.Caption := Copy( Movimento.FieldByName('saida').AsString, 12, 10);
      end;

      if Movimentotipocobranca.AsString = 'R' then begin
         Panel9.Caption := frmEstacionamento.Empresa.FieldByName( 'tolerancia' ).AsString + ' minutos';
         nTolerancia := frmEstacionamento.Empresa.FieldByName( 'tolerancia' ).AsInteger;
      end;
      if Movimentotipocobranca.AsString = 'F' then begin
         Panel9.Caption := frmEstacionamento.Empresa.FieldByName( 'toleranciaf' ).AsString + ' minutos';
         nTolerancia := frmEstacionamento.Empresa.FieldByName( 'toleranciaf' ).AsInteger;
      end;

      DifDias := DaySpan(StrToDateTime(DataSaida.Caption + ' ' + HoraSaida.Caption), Movimento.FieldByName('entrada').AsDateTime);
      dDifer := StrToDateTime(DataSaida.Caption + ' ' + HoraSaida.Caption)-Movimento.FieldByName('entrada').AsDateTime;
      DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
      Panel9.Caption := IntToStr(Trunc(DifDias)) + ' dias ' + FormatDateTime('hh "horas", nn "minutos e " ss " segundos"',dDifer );

      if Movimentoidmensalistas.AsInteger > 0 then begin
         Mensalistas.Locate('idmensalistas',Movimentoidmensalistas.AsInteger, [loPartialKey]);
      end;

      nTotalMinutos := (DifDias * 1440) + (nHoras*24) + nMinutos; //Converte diferença de datas em minutos
      if (nTotalMinutos <= nTolerancia) then begin
         nHoras := 0; DifDias := 0; nMinutos := nTolerancia;
         dDifer := IncMinute(dDifer, nTolerancia);
         DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
         cxCurrencyEdit3.Value := 0;
         end
      else begin
         DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
         if (nMinutos > nTolerancia) then nHoras := nHoras + 1;
         nTotalHoras := (Trunc(DifDias)*24) + nHoras;

         TabelaPreco.ParamByName('tc').Value := MovimentoTipoCobranca.AsString;
         TabelaPreco.ParamByName('tpm').Value := 'A';
         TabelaPreco.ParamByName('hora').Value := nTotalHoras;
         TabelaPreco.Refresh;
         if TabelaPreco.RecordCount > 0 then begin
            cxCurrencyEdit3.Value := TabelaPrecoValor.Value;
            if TabelaPrecoAdicional.Value > 0 then begin
               cxCurrencyEdit3.Value := cxCurrencyEdit3.Value + (((nTotalHoras-TabelaPrecoHorai.Value)+1)*TabelaPrecoAdicional.Value);
            end;
         end;
         if (MovimentoTipoCobranca.AsString = 'M') then cxCurrencyEdit3.Value := 0;
      end;
end;

procedure TfrmMovimento.Button4Click(Sender: TObject);
begin
  inherited;
  PageControl1.ActivePageIndex := 1;
  cxButton24.SetFocus;
end;

procedure TfrmMovimento.cxButton10Click(Sender: TObject);
begin
  inherited;
  if (PagtoMensalistaValorPago.Value = 0) then begin
     ShowMessage( 'Valor Pago não pode ser zero!' );
     Abort;
  end;
  PagtoMensalista.Post;
  PanelPagto.Visible := False;
end;

procedure TfrmMovimento.cxButton11Click(Sender: TObject);
begin
  inherited;
  PagtoMensalista.Cancel;
  PanelPagto.Visible := False;
end;

procedure TfrmMovimento.cxButton12Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmMovimento.cxButton13Click(Sender: TObject);
begin
//  inherited;
  Financeiro.ParamByName('datai').Value := cxDateEdit3.Date;
  Financeiro.ParamByName('dataf').Value := cxDateEdit4.Date;
  Financeiro.Refresh;

  SomaMensalista.ParamByName('datai').Value := cxDateEdit3.Date;
  SomaMensalista.ParamByName('dataf').Value := cxDateEdit4.Date;
  SomaMensalista.Refresh;

end;

procedure TfrmMovimento.cxButton14Click(Sender: TObject);
var Arquivo: TextFile;
    nX, nY: SmallInt;
    Cabecalho: TStringLIst;
    LinhaDados: String;
begin
  inherited;

  if not DirectoryExists('C:\tmp') then
     ForceDirectories('C:\tmp');

  DeleteFile('C:\tmp\padrao.csv');

  Cabecalho := TStringList.Create;
  AssignFile(Arquivo, 'c:\tmp\padrao.csv');
  ReWrite(Arquivo);
  Cabecalho := Financeiro.FieldList;
  nY := Cabecalho.Count-1;
  LinhaDados := '';
  For nX := 0 to nY do
  begin
    LinhaDados := LinhaDados + Cabecalho.Strings[nX] + ';';
  end;
  WriteLn(Arquivo, LinhaDados);
  nY := Financeiro.FieldCount-1;
  Financeiro.First;
  Financeiro.DisableControls;
  while not Financeiro.Eof do begin
    LinhaDados := '';
    For nX := 0 to nY do
    begin
      if Financeiro.FieldByName(Cabecalho.Strings[nX]).IsBlob then
         LinhaDados := LinhaDados + ' ' + ';'
      else
         LinhaDados := LinhaDados + Financeiro.FieldByName(Cabecalho.Strings[nX]).AsString+';';
    end;
    WriteLn(Arquivo, LinhaDados);
    Financeiro.Next;
  end;
//  Cabecalho.Free;
  CloseFile(Arquivo);
  Financeiro.EnableControls;
  Financeiro.First;

  ShellExecute(0,'open',PChar('C:\tmp\padrao.csv'),nil,nil,SW_SHOW);

end;

procedure TfrmMovimento.cxButton16Click(Sender: TObject);
var
 Memo1: TfrxMemoView; MemoE: TfrxMemoView;  ponteiro:pointer;
begin
   ponteiro := Movimento.GetBookmark;
   Movimento.DisableControls;

   Memo1 := Relatorio.FindObject('Memo12') as TfrxMemoView;
   Memo1.Text := 'Movimento: ' + DateTimeToStr(cxDateEdit1.Date) + ' a ' + DateTimeToStr(cxDateEdit2.Date);

   MemoE := Relatorio.FindObject('Memo1') as TfrxMemoView;
   MemoE.Text := frmEstacionamento.Empresa.FieldByName('FANTASIA').AsString;

   Relatorio.ShowReport(True);

   Movimento.EnableControls;
   Movimento.GotoBookmark(ponteiro);
end;

procedure TfrmMovimento.cxButton17Click(Sender: TObject);
begin
  inherited;
  Button3Click(Sender);
  Movimentovalorcobrado.Value := cxCurrencyEdit3.Value;
  Movimentopermanencia.Value := Panel9.Caption;
  Movimento.Post;
  PanelAltera.Visible := False;
end;

procedure TfrmMovimento.cxButton18Click(Sender: TObject);
begin
  inherited;
  Movimento.Cancel;
  PanelAltera.Visible := False;
end;

procedure TfrmMovimento.cxButton19Click(Sender: TObject);
begin
  inherited;
  Movimentovalorcobrado.Value := 0;
  Movimentopermanencia.Value := '';
  Movimentosaida.AsString := '';
  Movimento.Post;
  PanelAltera.Visible := False;
end;

procedure TfrmMovimento.bAlterarClick(Sender: TObject);
begin
  inherited;
  PanelAltera.Visible := True;
  Movimento.Edit;
  cxDBDateEdit2.SetFocus;
  Button3Click(Sender);
end;

procedure TfrmMovimento.bExcluirClick(Sender: TObject);
begin
  inherited;
  if MessageDlg( 'Deseja Realmente Excluir esta Movimentação ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
     Movimento.Delete;
     Movimento.Refresh;
  end;
end;

procedure TfrmMovimento.cxButton1Click(Sender: TObject);
Var cPlacaCamera: String;
begin
  inherited;
  if (Edit2.Text = '') then begin
     ShowMessage( 'Marca Modelo não pode estar em branco !!!' );
     Edit2.SetFocus;
     Abort;
  end;
  if (Edit3.Text = '') then begin
     ShowMessage( 'Cor não pode estar em branco !!!' );
     Edit3.SetFocus;
     Abort;
  end;
  if ((cxLookupComboBox1.Text = 'Mensalista') and (novaplaca = 'S')) then begin
     ShowMessage( 'Não é possível dar entrada para novas placas de mensalistas, favor cadastrar na opção mensalistas!' );
     Abort;
  end;

  TipoCob.Locate('descricao',cxLookupComboBox1.Text, [loPartialKey]);
  TipoVeiculo.Locate('descricao',cxLookupComboBox2.Text, [loPartialKey]);

  if (novaplaca = 'S') then begin
     cPlacaCamera := StringReplace(Edit1.Text, '-', '', [rfReplaceAll]);
     Placas.Append;
     Placas.FieldByName('placa').Value := Edit1.Text;
     Placas.FieldByName('marcamodelo').Value := Edit2.Text;
     Placas.FieldByName('cor').Value := Edit3.Text;
     Placas.FieldByName('tipocobranca').Value := TipoCobtipocobranca.AsString;
     Placas.FieldByName('idtipoveiculo').Value :=  TipoVeiculoidtipoveiculo.AsInteger;
     Placas.FieldByName('idmensalistas').Value := 0;
     Placas.Post;

     AtualizaStatusCaptura.ParamByName('placa').Value := cPlacaCamera;
     AtualizaStatusCaptura.ExecSQL;

     end
  else begin
     Placas.Edit;
     Placas.FieldByName('placa').Value := Edit1.Text;
     Placas.FieldByName('marcamodelo').Value := Edit2.Text;
     Placas.FieldByName('cor').Value := Edit3.Text;
     Placas.Post;
  end;
  // Rotina de Dar Entrada no movimento

  Placas.ParamByName('cplacas').AsString := Edit1.Text;
  Placas.Refresh;

  Movimento.Append;
  Movimento.FieldByName('idplaca').Value := Placasidplaca.Value;
  Movimento.FieldByName('placa').Value := Edit1.Text;
  Movimento.FieldByName('entrada').Value := Now;
  Movimento.FieldByName('marcamodelo').Value := Edit2.Text;
  Movimento.FieldByName('cor').Value := Edit3.Text;
  Movimento.FieldByName('idtipoveiculo').Value := TipoVeiculoidtipoveiculo.AsInteger;
  Movimento.FieldByName('tipocobranca').Value := TipoCobtipocobranca.AsString;
  Movimento.FieldByName('idtipopagto').Value := 0;
  Movimento.FieldByName('valorcobrado').Value := 0;
  Movimento.FieldByName('permanencia').Value := '';
  Movimento.FieldByName('tolerancia').Value := frmEstacionamento.Empresatolerancia.Value;
  Movimento.FieldByName('idmensalistas').Value := Placasidmensalistas.Value;
  Movimento.Post;
  Movimento.Refresh;

  Placa.Clear;

  if (cxLookupComboBox1.Text <> 'Mensalista') then begin
     if MessageDlg( 'Deseja emitir o recibo de ENTRADA ?', mtinformation, [mbYes,mbNo], 0 ) = mrYes then begin
        EmitirReciboClick(Sender);
     end;
  end;
  cxButton2Click(Sender);

  Placa.SetFocus;

end;

procedure TfrmMovimento.cxButton20Click(Sender: TObject);
Var cArquivo: String;
begin
  inherited;
  if Captura.Active then Captura.Close;
  Captura.ParamByName('placa').Value := cxMaskEdit1.Text;
  Captura.Open;

  Image4.Picture := nil;
  cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + cxMaskedit1.Text + '.jpg';
  if ((Captura.RecordCount > 0) and FileExists(cArquivo)) then
     Image4.Picture.LoadFromFile( cArquivo );

end;

procedure TfrmMovimento.cxButton21Click(Sender: TObject);
begin
  inherited;
  BuscaPlaca.Post;
end;

procedure TfrmMovimento.cxButton22Click(Sender: TObject);
begin
  inherited;
  BuscaPlaca.Cancel;
end;

procedure TfrmMovimento.cxButton23Click(Sender: TObject);
Var nEspacoEsquerda, x, i: Integer;
    cMensagem,cPorta: String;
    cEsp, cMarca, cCor: String;
    cPlacaCamera: String;
begin

   cPlacaCamera := Copy( PlacasNovas.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( PlacasNovas.FieldByName('placa').AsString, 4, 4 );
   BuscaPlaca.ParamByName('placa').Value := cPlacaCamera;
   BuscaPlaca.Refresh;
   cMarca := PlacasNovas.FieldByName('marca').AsString;
   cCor := PlacasNovas.FieldByName('cor').AsString;
   if BuscaPlaca.RecordCount > 0 then begin
      cMarca := BuscaPlaca.FieldByName('marcamodelo').AsString;
      cCor := BuscaPlaca.FieldByName('cor').AsString;
   end;

   nEspacoEsquerda := 1;

   try

   if (frmEstacionamento.Empresa.FieldByName('emitenaimpressora').AsString = 'S') then
      AssignFile( Arquivo, 'LPT1' )
   else
      AssignFile( Arquivo, 'C:\Temp\T.TXT' );

   Rewrite(Arquivo);

   //cesp := #27#15;
   cesp := ' '; //#27;

       Linha := 0;

       IrparaL(1, cesp );
       IrparaL(1, Space(nEspacoEsquerda) + 'ESTACIONAMENTO' );
       IrparaL(2, Space(nEspacoEsquerda) + frmEstacionamento.Empresa.FieldByName('fantasia').AsString );
       IrparaL(3, Space(nEspacoEsquerda) + 'CNPJ.......: ' + frmEstacionamento.Empresa.FieldByName('cnpj').AsString );
       IrparaL(4, Space(nEspacoEsquerda) + 'Endereco...: ' + frmEstacionamento.Empresa.FieldByName('endereco').AsString );
       IrparaL(5, Space(nEspacoEsquerda) + 'Mensagem...: ' + frmEstacionamento.Empresa.FieldByName('mensagemreciboent').AsString );
       IrparaL(6, Space(nEspacoEsquerda) + 'Telefone...: ' + frmEstacionamento.Empresa.FieldByName('telefone').AsString );
       IrparaL(7, Space(nEspacoEsquerda) + 'Data.......: ' + Copy( PlacasNovas.FieldByName('datahora').AsString, 1, 10 ));
       IrparaL(8, Space(nEspacoEsquerda) + 'Hora.......: ' + Copy( PlacasNovas.FieldByName('datahora').AsString, 12, 10 ));
       IrparaL(9, Space(nEspacoEsquerda) + 'Marca......: ' + cMarca );
      IrparaL(10, Space(nEspacoEsquerda) + 'Cor........: ' + cCor );
      IrparaL(11, Space(nEspacoEsquerda) + 'Placa......: ' + cPlacaCamera );
      IrparaL(12, '' );
      IrparaL(13, '' );
      IrparaL(14, '' );
      IrparaL(15, '' );
      IrparaL(16, #27#18 );
      IrparaL(17, #27#105 );

      Movimento.Locate( 'idmovimento', PlacasNovas.FieldByName('idmovimento').AsInteger, [loPartialKey]);
      Movimento.Edit;
      Movimento.FieldByName('tipoentrada').Value := 'A';
      Movimento.Post;

      PlacasNovas.Edit;
      PlacasNovas.FieldByName('STATUS').Value := 'X';
      PlacasNovas.Post;
      PlacasNovas.Refresh;

   except
      Messagedlg('Erro! Impressora não configurada na porta LPT1 !', MtError, [mbOk],0);
   end;
   CloseFile( Arquivo );
   PlacasNovas.Refresh;
end;

procedure TfrmMovimento.cxButton24Click(Sender: TObject);
begin
  inherited;
  BuscaPlaca.ParamByName('placa').Value := Copy( PlacasNovas.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( PlacasNovas.FieldByName('placa').AsString, 4, 4 );
  BuscaPlaca.Refresh;
  if BuscaPlaca.RecordCount > 0 then begin
     BuscaPlaca.Edit;
     cxDBTextEdit3.SetFocus;
  end;
end;

procedure TfrmMovimento.cxButton25Click(Sender: TObject);
begin
  inherited;
  if (PlacasNovas.State <> dsEdit) then
     PlacasNovas.Refresh;
end;

procedure TfrmMovimento.cxButton26Click(Sender: TObject);
begin
  inherited;
  if MessageDlg( 'Deseja excluir a captura desta placa! A Entrada será excluida e a placa também possibilitando dar uma entrada manual! Tem Certeza?', mtinformation, [mbYes,mbNo] , 0 ) = mrYes then begin
     // Apagando movimento
     ApagaMovimento.ParamByName('placa').Value := Copy( PlacasNovas.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( PlacasNovas.FieldByName('placa').AsString, 4, 4 );
     ApagaMovimento.ParamByName('entrada').Value := PlacasNovas.FieldByName('datahora').Value;
     ApagaMovimento.ExecSQL;

     // Removendo a placa
     BuscaPlaca.ParamByName('placa').Value := Copy( PlacasNovas.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( PlacasNovas.FieldByName('placa').AsString, 4, 4 );
     BuscaPlaca.Refresh;
     if BuscaPlaca.RecordCount > 0 then BuscaPlaca.Delete;

     PlacasNovas.Edit;
     PlacasNovas.FieldByName('STATUS').Value := 'X';
     PlacasNovas.Post;
     PlacasNovas.Refresh;
  end;
end;

procedure TfrmMovimento.cxButton2Click(Sender: TObject);
begin
  inherited;
  novaplaca := 'X';
  Edit1.Clear;
  Edit2.Clear;
  Edit3.Clear;
  cxLookupComboBox1.Clear;
  cxLookupComboBox2.Clear;
  Edit7.Clear;
  cxButton1.Enabled := False;
  cxButton2.Enabled := False;
  Edit7.Visible := True;
  Label22.Visible := True;

  Placa.Clear;
  Placa.SetFocus;

end;

procedure TfrmMovimento.cxButton3Click(Sender: TObject);
Var cPlacaCamera: String;
begin
  inherited;
  if (Edit5.Text = '') then begin
     ShowMessage( 'Marca Modelo não pode estar em branco !!!' );
     Edit5.SetFocus;
     Abort;
  end;
  if (Edit6.Text = '') then begin
     ShowMessage( 'Cor não pode estar em branco !!!' );
     Edit6.SetFocus;
     Abort;
  end;
  if Placasidmensalistas.AsInteger = 0 then begin
     if (cxLookupComboBox5.Text = '') then begin
        ShowMessage( 'Forma de Pagamento não pode estar em branco !!!' );
        cxLookupComboBox5.SetFocus;
        Abort;
     end;
  end;
  // Rotina de Saida

  Placas.Edit;
  Placasmarcamodelo.AsString := Edit5.Text;
  Placascor.AsString := Edit6.Text;
  Placas.Post;

  TipoPagto.Locate('descricao',cxLookupComboBox5.Text, [loPartialKey]);

  ConsultaMovE.Edit;
  ConsultaMovE.FieldByName('saida').Value := Now;
  if (ConsultaMovE.FieldByName('idmensalistas').AsInteger = 0) then
     ConsultaMovE.FieldByName('idtipopagto').Value := TipoPagtoidtipopagto.Value;
  ConsultaMovE.FieldByName('valorcobrado').Value := cxCurrencyEdit1.Value;
  ConsultaMovE.FieldByName('permanencia').Value := PanelPermanencia.Caption;
  ConsultaMovE.Post;

  Movimento.Refresh;

  cPlacaCamera := StringReplace(Edit4.Text, '-', '', [rfReplaceAll]);
  AtualizaStatusCaptura.ParamByName('placa').Value := cPlacaCamera;
  AtualizaStatusCaptura.ExecSQL;

  Placa.Clear;

  if (cxLookupComboBox3.Text <> 'Mensalista') then begin
     if MessageDlg( 'Deseja emitir o recibo de SAIDA ?', mtinformation, [mbYes,mbNo], 0 ) = mrYes then begin
        EmitirReciboClick(Sender);
     end;
  end;

  cxButton4Click(Sender);

  Placa.SetFocus;
  PageControl1.ActivePageIndex := 0;

end;

procedure TfrmMovimento.cxButton4Click(Sender: TObject);
begin
  inherited;
  Edit4.Clear;
  Edit5.Clear;
  Edit6.Clear;
  cxLookupComboBox3.Clear;
  cxLookupComboBox4.Clear;
  Edit8.Clear;
  cxButton3.Enabled := False;
  cxButton4.Enabled := False;
  PanelTolerancia.Caption := '';
  PanelPermanencia.Caption := '';
  DataEntrada.Caption := '';
  HoraEntrada.Caption := '';

  saidalida := 'N';

  Label18.Visible := True;
  cxLookupComboBox5.Visible := True;
  Label19.Visible := True;
  cxCurrencyEdit1.Visible := True;

  cxLookupComboBox5.Text := '';
  cxCurrencyEdit1.Value := 0;

  Placa.Clear;
  Placa.SetFocus;

end;

procedure TfrmMovimento.cxButton5Click(Sender: TObject);
Var cTipo: String;
begin
  inherited;

  Movimento.Close;
  Movimento.SQL.Text := 'select * from movimento where entrada >= :datai and entrada <= :dataf';

  if (RadioGroup2.ItemIndex = 1) then cTipo := 'M';
  if (RadioGroup2.ItemIndex = 2) then cTipo := 'C';
  if (RadioGroup2.ItemIndex = 3) then cTipo := 'E';
  if (RadioGroup2.ItemIndex = 4) then cTipo := 'S';
  if (RadioGroup2.ItemIndex = 5) then cTipo := 'A';

  if RadioGroup2.ItemIndex > 0 then begin
     Movimento.SQL.Add( ' and tipoentrada = ' + '''' + cTipo + '''' );
  end;

  Movimento.ParamByName('datai').Value := cxDateEdit1.Date;
  Movimento.ParamByName('dataf').Value := cxDateEdit2.Date;
  Movimento.Open;

  bExcluir.Enabled := ((Movimento.RecordCount > 0) and (UsuarioSistema <> 'Funcionario'));
  bAlterar.Enabled := ((Movimento.RecordCount > 0) and (UsuarioSistema <> 'Funcionario'));

end;

procedure TfrmMovimento.cxButton6Click(Sender: TObject);
var Arquivo: TextFile;
    nX, nY: SmallInt;
    Cabecalho: TStringLIst;
    LinhaDados: String;
begin
  inherited;

  if not DirectoryExists('C:\tmp') then
     ForceDirectories('C:\tmp');

  DeleteFile('C:\tmp\padrao.csv');

  Cabecalho := TStringList.Create;
  AssignFile(Arquivo, 'c:\tmp\padrao.csv');
  ReWrite(Arquivo);
  Cabecalho := Movimento.FieldList;
  nY := Cabecalho.Count-1;
  LinhaDados := '';
  For nX := 0 to nY do
  begin
    LinhaDados := LinhaDados + Cabecalho.Strings[nX] + ';';
  end;
  WriteLn(Arquivo, LinhaDados);
  nY := Movimento.FieldCount-1;
  Movimento.First;
  Movimento.DisableControls;
  while not Movimento.Eof do begin
    LinhaDados := '';
    For nX := 0 to nY do
    begin
      if Movimento.FieldByName(Cabecalho.Strings[nX]).IsBlob then
         LinhaDados := LinhaDados + ' ' + ';'
      else
         LinhaDados := LinhaDados + Movimento.FieldByName(Cabecalho.Strings[nX]).AsString+';';
    end;
    WriteLn(Arquivo, LinhaDados);
    Movimento.Next;
  end;
//  Cabecalho.Free;
  CloseFile(Arquivo);
  Movimento.EnableControls;
  Movimento.First;

  ShellExecute(0,'open',PChar('C:\tmp\padrao.csv'),nil,nil,SW_SHOW);

end;



procedure TfrmMovimento.cxButton7Click(Sender: TObject);
begin
  inherited;
  PanelPagto.Visible := True;
  cxDBLookupComboBox1.SetFocus;
  PagtoMensalista.Append;
end;

procedure TfrmMovimento.cxButton8Click(Sender: TObject);
begin
  inherited;
  PanelPagto.Visible := True;
  cxDBLookupComboBox1.SetFocus;
  PagtoMensalista.Edit;
end;

procedure TfrmMovimento.cxButton9Click(Sender: TObject);
begin
  inherited;
  if MessageDlg( 'Deseja Realmente Excluir este Pagto ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then
     PagtoMensalista.Delete;
end;

procedure TfrmMovimento.cxDateEdit5Exit(Sender: TObject);
begin
  inherited;
  DataSaida.Caption := Copy( DateTimeToStr(cxDateEdit5.Date),1,10);
  HoraSaida.Caption := Copy( DateTimeToStr(cxDateEdit5.Date),12, 10);
end;

procedure TfrmMovimento.cxDBDateEdit2Exit(Sender: TObject);
begin
  inherited;
  Button3Click(Sender);
end;

procedure TfrmMovimento.cxDBDateEdit3Exit(Sender: TObject);
begin
  inherited;
  Button3Click(Sender);
end;

procedure TfrmMovimento.cxLookupComboBox1Exit(Sender: TObject);
begin
  inherited;
{  if ((not cxLookupComboBox1.Properties.ReadOnly) and (cxLookupComboBox1.Text = 'Mensalista')) then begin
     ShowMessage( 'Não é permitido alterar o tipo para mensalista !!!' );
     TipoCob.Locate('tipocobranca',Placastipocobranca.AsString, [loPartialKey]);
     cxLookupComboBox1.Text := TipoCobdescricao.AsString;
     cxLookupComboBox1.SetFocus;
  end;}
end;

procedure TfrmMovimento.cxLookupComboBox3Exit(Sender: TObject);
begin
  inherited;
{  if ((not cxLookupComboBox3.Properties.ReadOnly) and (cxLookupComboBox3.Text = 'Mensalista')) then begin
     ShowMessage( 'Não é permitido alterar o tipo para mensalista !!!' );
     if (ConsultaMovE.FieldByName('tipocobranca').AsString = 'R') then cxLookupComboBox3.Text := 'Rotativo';
     if (ConsultaMovE.FieldByName('tipocobranca').AsString = 'F') then cxLookupComboBox3.Text := 'Funcionário';
     cxLookupComboBox3.SetFocus;
  end;}
end;

procedure TfrmMovimento.DSBuscaPlacaDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  cxDBTextEdit3.Enabled := (BuscaPlaca.State = dsEdit);
  cxDBTextEdit5.Enabled := (BuscaPlaca.State = dsEdit);
  cxDBLookupComboBox3.Enabled := (BuscaPlaca.State = dsEdit);
  cxDBCheckBox1.Enabled := ((UsuarioSistema = 'Administrador') and (BuscaPlaca.State = dsEdit));
  cxButton21.Enabled := (BuscaPlaca.State = dsEdit);
  cxButton22.Enabled := (BuscaPlaca.State = dsEdit);
  cxButton24.Enabled := (BuscaPlaca.RecordCount > 0);
  cxButton23.Enabled := (BuscaPlaca.RecordCount > 0);
end;

procedure TfrmMovimento.DSMovimentoMDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  if PagtoMensalista.Active then
     EmitirRecibo.Visible := ((PagtoMensalista.RecordCount > 0) and (PageControl1.ActivePageIndex = 3));
end;

procedure TfrmMovimento.DSPagtoMensalistaDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  cxButton8.Enabled := ((not (PagtoMensalista.State in [dsEdit,dsInsert])) and (PagtoMensalista.RecordCount > 0));
  cxButton9.Enabled := (PagtoMensalista.RecordCount > 0);
  EmitirRecibo.Visible := cxButton9.Enabled;
  cxButton15.Visible := cxButton9.Enabled;
end;

procedure TfrmMovimento.DSPagtoMensalistaStateChange(Sender: TObject);
begin
  inherited;
  cxButton8.Enabled := (PagtoMensalista.State in [dsEdit,dsInsert]);
end;

procedure TfrmMovimento.DSPlacasNovasDataChange(Sender: TObject; Field: TField);
Var cArquivo: String;
begin
  inherited;
  if PlacasNovas.Active then begin
     cxButton24.Enabled := (PlacasNovas.RecordCount > 0);
     cxButton23.Enabled := (PlacasNovas.RecordCount > 0);
     cxButton26.Enabled := (PlacasNovas.RecordCount > 0);
     BuscaPlaca.ParamByName('placa').Value := Copy( PlacasNovas.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( PlacasNovas.FieldByName('placa').AsString, 4, 4 );
     BuscaPlaca.Refresh;
     cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + PlacasNovasPlaca.AsString + '.jpg';
     Image1.Picture := nil;
     if ((PlacasNovas.RecordCount > 0) and FileExists(cArquivo)) then
        Image1.Picture.LoadFromFile( cArquivo );
  end;
end;

procedure TfrmMovimento.Edit1Exit(Sender: TObject);
Var cArquivo: String;
begin
  inherited;
  Placas.Refresh;
  ConsultaMovE.Refresh;

  if Edit1.Text <> '' then begin

     Placas.ParamByName('cplacas').AsString := Edit1.Text;
     Placas.Refresh;

     if Placasnaocobra.AsString = 'S' then begin
        ShowMessage( 'Placa não é permitida emissão da entrada, não será cobrada!' );
        Abort;
     end;

     Edit7.Visible := True;
     Edit7.Clear;
     Label22.Visible := True;
     if Placas.RecordCount = 0 then begin
//        cxLookupComboBox1.Properties.ReadOnly := False;
        cxLookupComboBox2.Properties.ReadOnly := False;
        Edit7.ReadOnly := False;

        Edit2.SetFocus;
        cxLookupComboBox1.Text := 'Rotativo';
        cxLookupComboBox2.Text := 'Carro';
        novaplaca := 'S';
        Edit7.Visible := False;
        Label22.Visible := False;
        cxButton1.Enabled := True; cxButton2.Enabled := True;

        end
     else begin
        ConsultaMovE.ParamByName('cplaca').AsString := Edit1.Text;
        ConsultaMovE.Refresh;
        if (ConsultaMovE.RecordCount > 0) then begin
           ShowMessage( 'A Placa ' + Edit1.Text + ' deu entrada no dia ' + ConsultaMovE.FieldByName('entrada').AsString + ' Entrada não permitida, favor dar saida!' );
           novaplaca := 'X';
           Edit1.Clear;
           Edit1.SetFocus;
           Abort;
        end;
        Edit2.Text := Placas.FieldByName('marcamodelo').AsString;
        Edit3.Text := Placas.FieldByName('cor').AsString;
        Tipocob.Filtered := (Placastipocobranca.AsString <> 'M');
        TipoCob.Locate('tipocobranca',Placastipocobranca.AsString, [loPartialKey]);
        cxLookupComboBox1.Text := TipoCobdescricao.AsString;
        TipoVeiculo.Locate('idtipoveiculo',Placasidtipoveiculo.AsInteger, [loPartialKey]);
        cxLookupComboBox2.Text := TipoVeiculodescricao.AsString;
        cxLookupComboBox1.Properties.ReadOnly := (Placastipocobranca.AsString = 'M');
        cxLookupComboBox2.Properties.ReadOnly := True;
        novaplaca := 'N';
        if Placasidmensalistas.AsInteger > 0 then begin
           Mensalistas.Locate('idmensalistas',Placasidmensalistas.AsInteger, [loPartialKey]);
           Edit7.Text := Mensalistasnome.AsString + ' - ' + Mensalistastelefone.AsString;
           Label22.Visible := True;
           Edit7.Visible := True;
           end
        else begin
           Label22.Visible := False;
           Edit7.Visible := False;
           Edit7.Clear;
        end;
        Edit7.ReadOnly := True;
        cxButton1.Enabled := True; cxButton2.Enabled := True;
     end;
   end;
   Image3.Picture := nil;
   cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + StringReplace(Edit1.Text, '-', '', [rfReplaceAll, rfIgnoreCase]) + '.jpg';
   if FileExists(cArquivo) then Image3.Picture.LoadFromFile( cArquivo );

end;

procedure TfrmMovimento.Edit4Exit(Sender: TObject);
Var difdias: Double;
    dEntrada: TDateTime;
    dSaida: TDateTime;
    dDifer: TDateTime;
    nMinutos, nHoras, nSegundos, nMSec: Word;
    nTotalMinutos: Real;
    nTolerancia: Integer;
    cArquivo: String;
begin
  inherited;

  saidalida := 'N';
  nTotalHoras := 0;

  Label18.Visible := True;
  cxLookupComboBox5.Visible := True;
  Label19.Visible := True;
  cxCurrencyEdit1.Visible := True;

  cxLookupComboBox5.Text := '';
  cxCurrencyEdit1.Value := 0;

  Placas.Refresh;
  ConsultaMovE.Refresh;

  if Edit4.Text <> '   -    ' then begin

      Placas.ParamByName('cplacas').AsString := Edit4.Text;
      Placas.Refresh;

      if Placas.RecordCount = 0 then begin
         ShowMessage( 'Placa não existe !!!' );
         Edit4.Clear;
         Edit4.SetFocus;
         Abort;
      end;

      ConsultaMovE.ParamByName('cplaca').AsString := Edit4.Text;
      ConsultaMovE.Refresh;
      if (ConsultaMovE.RecordCount = 0) then begin
         ShowMessage( 'A Placa ' + Edit1.Text + ' não deu entrada' );
         Edit4.Clear;
         Edit4.SetFocus;
         Abort;
      end;

      Image2.Picture := nil;
      cArquivo := frmEstacionamento.Empresa.FieldByName('imagemcarros').AsString + '\' + StringReplace(Edit4.Text, '-', '', [rfReplaceAll, rfIgnoreCase]) + '.jpg';
      if FileExists(cArquivo) then Image2.Picture.LoadFromFile( cArquivo );

      saidalida := 'S';

      cxButton3.Enabled := True;
      cxButton4.Enabled := True;

      DataEntrada.Caption := Copy( ConsultaMovE.FieldByName('entrada').AsString, 1, 10);
      HoraEntrada.Caption := Copy( ConsultaMovE.FieldByName('entrada').AsString, 12, 10);

      HoraSaida.Caption := TimeToStr(Now);

      cxLookupComboBox5.Text := 'Dinheiro';
      cxLookupComboBox5.ItemIndex := 1;

      Label23.Visible := (ConsultaMovEtipocobranca.AsString = 'M');
      Edit8.Visible := (ConsultaMovEtipocobranca.AsString = 'M');

      if ConsultaMovEtipocobranca.AsString = 'R' then begin
         PanelTolerancia.Caption := frmEstacionamento.Empresa.FieldByName( 'tolerancia' ).AsString + ' minutos';
         nTolerancia := frmEstacionamento.Empresa.FieldByName( 'tolerancia' ).AsInteger;
      end;
      if ConsultaMovEtipocobranca.AsString = 'F' then begin
         PanelTolerancia.Caption := frmEstacionamento.Empresa.FieldByName( 'toleranciaf' ).AsString + ' minutos';
         nTolerancia := frmEstacionamento.Empresa.FieldByName( 'toleranciaf' ).AsInteger;
      end;

      DifDias := DaySpan(StrToDateTime(DataSaida.Caption + ' ' + HoraSaida.Caption), ConsultaMovE.FieldByName('entrada').AsDateTime);
      dDifer := StrToDateTime(DataSaida.Caption + ' ' + HoraSaida.Caption)-ConsultaMovE.FieldByName('entrada').AsDateTime;
      DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
      PanelPermanencia.Caption := IntToStr(Trunc(DifDias)) + ' dias ' + FormatDateTime('hh "horas", nn "minutos e " ss " segundos"',dDifer );

      Edit5.Text := Placas.FieldByName('marcamodelo').AsString;
      Edit6.Text := Placas.FieldByName('cor').AsString;
      Tipocob.Filtered := (Placastipocobranca.AsString <> 'M');
      TipoCob.Locate('tipocobranca',ConsultaMovEtipocobranca.AsString, [loPartialKey]);
      cxLookupComboBox3.Text := TipoCobdescricao.AsString;
      TipoVeiculo.Locate('idtipoveiculo',Placasidtipoveiculo.AsInteger, [loPartialKey]);
      cxLookupComboBox4.Text := TipoVeiculodescricao.AsString;
      cxLookupComboBox3.Properties.ReadOnly := (ConsultaMovEtipocobranca.AsString = 'M');
      cxLookupComboBox4.Properties.ReadOnly := True;
      if Placasidmensalistas.AsInteger > 0 then begin
         Mensalistas.Locate('idmensalistas',Placasidmensalistas.AsInteger, [loPartialKey]);
         Edit8.Text := Mensalistasnome.AsString + ' - ' + Mensalistastelefone.AsString;
         Label18.Visible := False;
         cxLookupComboBox5.Visible := False;
         Label19.Visible := False;
         cxCurrencyEdit1.Visible := False;
         end
      else begin
         Edit8.Clear;
      end;

      nTotalMinutos := (DifDias * 1440) + (nHoras*24) + nMinutos; //Converte diferença de datas em minutos
      if (nTotalMinutos <= nTolerancia) then begin
         nHoras := 0; DifDias := 0; nMinutos := nTolerancia;
         dDifer := IncMinute(dDifer, nTolerancia);
         DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
         cxCurrencyEdit1.Value := 0;
         end
      else begin
         DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
         if (nMinutos > nTolerancia) then nHoras := nHoras + 1;
         nTotalHoras := (Trunc(DifDias)*24) + nHoras;

         TabelaPreco.ParamByName('tc').Value := TipoCobTipoCobranca.AsString;
         TabelaPreco.ParamByName('tpm').Value := 'A';
         TabelaPreco.ParamByName('hora').Value := nTotalHoras;
         TabelaPreco.Refresh;
         if TabelaPreco.RecordCount > 0 then begin
            cxCurrencyEdit1.Value := TabelaPrecoValor.Value;
            if TabelaPrecoAdicional.Value > 0 then begin
               cxCurrencyEdit1.Value := cxCurrencyEdit1.Value + (((nTotalHoras-TabelaPrecoHorai.Value)+1)*TabelaPrecoAdicional.Value);
            end;
         end;
         if (TipoCobTipoCobranca.AsString = 'M') then cxCurrencyEdit1.Value := 0;
      end;
  end;
end;

procedure TfrmMovimento.EmitirReciboClick(Sender: TObject);
Var nEspacoEsquerda, x, i: Integer;
    cMensagem,cPorta: String;
    cEsp: String;
begin

   nEspacoEsquerda := 1;

   try

   if (frmEstacionamento.Empresa.FieldByName('emitenaimpressora').AsString = 'S') then
      AssignFile( Arquivo, 'LPT1' )
   else
      AssignFile( Arquivo, 'C:\Temp\T.TXT' );

   Rewrite(Arquivo);

   //cesp := #27#15;
   cesp := ' '; //#27;

   if (PageControl1.ActivePageIndex = 0) then begin
       //Recibo de Entrada
       Linha := 0;

       cMensagem := 'Recibo de Entrada Impresso com Sucesso !!!';

       IrparaL(1, cesp );
       IrparaL(1, Space(nEspacoEsquerda) + 'ESTACIONAMENTO' );
       IrparaL(2, Space(nEspacoEsquerda) + frmEstacionamento.Empresa.FieldByName('fantasia').AsString );
       IrparaL(3, Space(nEspacoEsquerda) + 'CNPJ.......: ' + frmEstacionamento.Empresa.FieldByName('cnpj').AsString );
       IrparaL(4, Space(nEspacoEsquerda) + 'Endereco...: ' + frmEstacionamento.Empresa.FieldByName('endereco').AsString );
       IrparaL(5, Space(nEspacoEsquerda) + 'Mensagem...: ' + frmEstacionamento.Empresa.FieldByName('mensagemreciboent').AsString );
       IrparaL(6, Space(nEspacoEsquerda) + 'Telefone...: ' + frmEstacionamento.Empresa.FieldByName('telefone').AsString );
       IrparaL(7, Space(nEspacoEsquerda) + 'Data.......: ' + Copy( Movimento.FieldByName('entrada').AsString, 1, 10 ));
       IrparaL(8, Space(nEspacoEsquerda) + 'Hora.......: ' + Copy( Movimento.FieldByName('entrada').AsString, 12, 10 ));
       IrparaL(9, Space(nEspacoEsquerda) + 'Marca......: ' + Edit2.Text );
      IrparaL(10, Space(nEspacoEsquerda) + 'Cor........: ' + Edit3.Text );
      IrparaL(11, Space(nEspacoEsquerda) + 'Placa......: ' + Edit1.Text );
      IrparaL(12, '' );
      IrparaL(13, '' );
      IrparaL(14, '' );
      IrparaL(15, '' );
      IrparaL(16, #27#18 );
      IrparaL(17, #27#105 );

      Movimento.Edit;
      Movimento.FieldByName('tipoentrada').Value := 'E';
      Movimento.Post;

   end;

   if (PageControl1.ActivePageIndex = 2) then begin
       //Recibo de Saida
       Linha := 0;

       cMensagem := 'Recibo de Saída Impresso com Sucesso !!!';

            IrparaL(1, cesp );
            IrparaL(1, Space(nEspacoEsquerda) + 'ESTACIONAMENTO' );
            IrparaL(2, Space(nEspacoEsquerda) + frmEstacionamento.Empresa.FieldByName('fantasia').AsString );
            IrparaL(3, Space(nEspacoEsquerda) + 'CNPJ........: ' + frmEstacionamento.Empresa.FieldByName('cnpj').AsString );
            IrparaL(4, Space(nEspacoEsquerda) + 'Endereco....: ' + frmEstacionamento.Empresa.FieldByName('endereco').AsString );
            IrparaL(5, Space(nEspacoEsquerda) + 'Telefone....: ' + frmEstacionamento.Empresa.FieldByName('telefone').AsString );
        if Edit8.Visible then Begin
            IrparaL(6, Space(nEspacoEsquerda) + 'Nome........: ' + MensalistasNome.AsString );
            IrparaL(7, Space(nEspacoEsquerda) + 'Telefone....: ' + MensalistasTelefone.AsString );
            IrparaL(8, Space(nEspacoEsquerda) + 'Data Entrada: ' + Copy( ConsultaMovE.FieldByName('entrada').AsString, 1, 10 ));
            IrparaL(9, Space(nEspacoEsquerda) + 'Hora Entrada: ' + Copy( ConsultaMovE.FieldByName('entrada').AsString, 12, 10 ));
           IrparaL(10, Space(nEspacoEsquerda) + 'Data Saida..: ' + Copy( ConsultaMovE.FieldByName('saida').AsString, 1, 10 ));
           IrparaL(11, Space(nEspacoEsquerda) + 'Hora Saida..: ' + Copy( ConsultaMovE.FieldByName('saida').AsString, 12, 10 ));
           IrparaL(12, Space(nEspacoEsquerda) + 'Marca.......: ' + Edit5.Text );
           IrparaL(13, Space(nEspacoEsquerda) + 'Cor.........: ' + Edit6.Text );
           IrparaL(14, Space(nEspacoEsquerda) + 'Placa.......: ' + Edit4.Text );
           IrparaL(15, Space(nEspacoEsquerda) + 'Valor Pago..: ' + FloatToStrF( cxCurrencyEdit1.Value, ffCurrency, 8, 2 ));
           IrparaL(16, '' );
           IrparaL(17, '' );
           IrparaL(18, '' );
           IrparaL(19, '' );
           IrparaL(20, #27#18 );
           IrparaL(21, #27#105 );
           End
        else begin
            IrparaL(6, Space(nEspacoEsquerda) + 'Data Entrada: ' + Copy( ConsultaMovE.FieldByName('entrada').AsString, 1, 10 ));
            IrparaL(7, Space(nEspacoEsquerda) + 'Hora Entrada: ' + Copy( ConsultaMovE.FieldByName('entrada').AsString, 12, 10 ));
            IrparaL(8, Space(nEspacoEsquerda) + 'Data Saida..: ' + Copy( ConsultaMovE.FieldByName('saida').AsString, 1, 10 ));
            IrparaL(9, Space(nEspacoEsquerda) + 'Hora Saida..: ' + Copy( ConsultaMovE.FieldByName('saida').AsString, 12, 10 ));
           IrparaL(10, Space(nEspacoEsquerda) + 'Marca.......: ' + Edit5.Text );
           IrparaL(11, Space(nEspacoEsquerda) + 'Cor.........: ' + Edit6.Text );
           IrparaL(12, Space(nEspacoEsquerda) + 'Placa.......: ' + Edit4.Text );
           IrparaL(13, Space(nEspacoEsquerda) + 'Valor Pago..: ' + FloatToStrF( cxCurrencyEdit1.Value, ffCurrency, 8, 2 ));
           IrparaL(14, '' );
           IrparaL(15, '' );
           IrparaL(16, '' );
           IrparaL(17, '' );
           IrparaL(18, #27#18 );
           IrparaL(19, #27#105 );
        end;

        ConsultaMovE.Edit;
        ConsultaMovE.FieldByName('tipoentrada').Value := 'S';
        ConsultaMovE.Post;

   end;

   if (PageControl1.ActivePageIndex = 3) then begin
       //Recibo do Mensalista
       Linha := 0;

       cMensagem := 'Recibo do Mensalista Impresso com Sucesso !!!';

        IrparaL(1, cesp );
        IrparaL(1, Space(nEspacoEsquerda) + 'ESTACIONAMENTO' );
        IrparaL(2, Space(nEspacoEsquerda) + frmEstacionamento.Empresa.FieldByName('fantasia').AsString );
        IrparaL(3, Space(nEspacoEsquerda) + 'CNPJ........: ' + frmEstacionamento.Empresa.FieldByName('cnpj').AsString );
        IrparaL(4, Space(nEspacoEsquerda) + 'Nome........: ' + MensalistasNome.AsString );
        IrparaL(5, Space(nEspacoEsquerda) + 'Endereco....: ' + frmEstacionamento.Empresa.FieldByName('endereco').AsString );
        IrparaL(6, Space(nEspacoEsquerda) + 'Telefone....: ' + frmEstacionamento.Empresa.FieldByName('telefone').AsString );
        IrparaL(7, Space(nEspacoEsquerda) + 'Marca.......: ' + Veiculosplaca.AsString );
        IrparaL(8, Space(nEspacoEsquerda) + 'Cor.........: ' + Veiculosmarcamodelo.AsString );
        IrparaL(9, Space(nEspacoEsquerda) + 'Placa.......: ' + Veiculoscor.AsString );
       IrparaL(10, Space(nEspacoEsquerda) + 'Data Pagto..: ' + PagtoMensalistaDataPagto.AsString );
       IrparaL(11, Space(nEspacoEsquerda) + 'Referente a.: ' + PagtoMensalistaobs.AsString );
       IrparaL(12, Space(nEspacoEsquerda) + 'Valor Pago..: ' + FloatToStrF( PagtoMensalistaValorPago.Value, ffCurrency, 8, 2 ));
       IrparaL(13, '' );
       IrparaL(14, '' );
       IrparaL(15, '' );
       IrparaL(16, '' );
       IrparaL(17, #27#18 );
       IrparaL(18, #27#105 );

   end;
   if (PageControl1.ActivePageIndex = 4) then begin
       //Recibo de Entrada e Saida - Tela de Consulta de dados
       Linha := 0;

       cMensagem := 'Recibo Impresso com Sucesso !!!';

       if ((RadioGroup1.ItemIndex = 0) or (RadioGroup1.ItemIndex = 1)) then begin
          IrparaL(1, cesp );
          IrparaL(1, Space(nEspacoEsquerda) + 'ESTACIONAMENTO' );
          IrparaL(2, Space(nEspacoEsquerda) + frmEstacionamento.Empresa.FieldByName('fantasia').AsString );
          IrparaL(3, Space(nEspacoEsquerda) + 'CNPJ.......: ' + frmEstacionamento.Empresa.FieldByName('cnpj').AsString );
          IrparaL(4, Space(nEspacoEsquerda) + 'Endereço...: ' + frmEstacionamento.Empresa.FieldByName('endereco').AsString );
          IrparaL(5, Space(nEspacoEsquerda) + 'Mensagem...: ' + frmEstacionamento.Empresa.FieldByName('mensagemreciboent').AsString );
          IrparaL(6, Space(nEspacoEsquerda) + 'Telefone...: ' + frmEstacionamento.Empresa.FieldByName('telefone').AsString );
          IrparaL(7, Space(nEspacoEsquerda) + 'Data.......: ' + Copy( Movimento.FieldByName('entrada').AsString, 1, 10 ));
          IrparaL(8, Space(nEspacoEsquerda) + 'Hora.......: ' + Copy( Movimento.FieldByName('entrada').AsString, 12, 10 ));
          IrparaL(9, Space(nEspacoEsquerda) + 'Marca......: ' + Movimentomarcamodelo.AsString );
         IrparaL(10, Space(nEspacoEsquerda) + 'Cor........: ' + Movimentocor.AsString );
         IrparaL(11, Space(nEspacoEsquerda) + 'Placa......: ' + Movimentoplaca.AsString );
         IrparaL(12, '' );
         IrparaL(13, '' );
         IrparaL(14, '' );
         IrparaL(15, '' );
         IrparaL(16, #27#18 );
         IrparaL(17, #27#105 );

         Movimento.Edit;
         Movimento.FieldByName('tipoentrada').Value := 'E';
         Movimento.Post;

      end;

      if ((RadioGroup1.ItemIndex = 0) or (RadioGroup1.ItemIndex = 2)) then begin
         x := 0;
         if (RadioGroup1.ItemIndex = 0) then x := 13;
         if (Movimentosaida.AsString <> '') then begin
                IrparaL(x+1, Space(nEspacoEsquerda) + 'ESTACIONAMENTO' );
                IrparaL(x+2, Space(nEspacoEsquerda) + frmEstacionamento.Empresa.FieldByName('fantasia').AsString );
                IrparaL(x+3, Space(nEspacoEsquerda) + 'CNPJ........: ' + frmEstacionamento.Empresa.FieldByName('cnpj').AsString );
                IrparaL(x+4, Space(nEspacoEsquerda) + 'Endereco....: ' + frmEstacionamento.Empresa.FieldByName('endereco').AsString );
                IrparaL(x+5, Space(nEspacoEsquerda) + 'Telefone....: ' + frmEstacionamento.Empresa.FieldByName('telefone').AsString );
            if Movimentotipocobranca.AsString = 'M' then begin
               Mensalistas.Locate('idmensalistas', Movimentoidmensalistas.AsInteger, [loPartialKey] );
                IrparaL(x+6, Space(nEspacoEsquerda) + 'Nome........: ' + MensalistasNome.AsString );
                IrparaL(x+7, Space(nEspacoEsquerda) + 'Telefone....: ' + MensalistasTelefone.AsString );
                IrparaL(x+8, Space(nEspacoEsquerda) + 'Data Entrada: ' + Copy( Movimento.FieldByName('entrada').AsString, 1, 10 ));
                IrparaL(x+9, Space(nEspacoEsquerda) + 'Hora Entrada: ' + Copy( Movimento.FieldByName('entrada').AsString, 12, 10 ));
               IrparaL(x+10, Space(nEspacoEsquerda) + 'Data Saida..: ' + Copy( Movimento.FieldByName('saida').AsString, 1, 10 ));
               IrparaL(x+11, Space(nEspacoEsquerda) + 'Hora Saida..: ' + Copy( Movimento.FieldByName('saida').AsString, 12, 10 ));
               IrparaL(x+12, Space(nEspacoEsquerda) + 'Marca.......: ' + Movimentomarcamodelo.AsString );
               IrparaL(x+13, Space(nEspacoEsquerda) + 'Cor.........: ' + Movimentocor.AsString );
               IrparaL(x+14, Space(nEspacoEsquerda) + 'Placa.......: ' + Movimentoplaca.AsString );
               IrparaL(x+15, Space(nEspacoEsquerda) + 'Valor Pago..: ' + FloatToStrF( Movimentovalorcobrado.Value, ffCurrency, 8, 2 ));
               IrparaL(x+16, '' );
               IrparaL(x+17, '' );
               IrparaL(x+18, '' );
               IrparaL(x+19, '' );
               IrparaL(x+20, #27#18 );
               IrparaL(x+21, #27#105 );
               end
            else begin
                IrparaL(x+6, Space(nEspacoEsquerda) + 'Data Entrada: ' + Copy( Movimento.FieldByName('entrada').AsString, 1, 10 ));
                IrparaL(x+7, Space(nEspacoEsquerda) + 'Hora Entrada: ' + Copy( Movimento.FieldByName('entrada').AsString, 12, 10 ));
                IrparaL(x+8, Space(nEspacoEsquerda) + 'Data Saida..: ' + Copy( Movimento.FieldByName('saida').AsString, 1, 10 ));
                IrparaL(x+9, Space(nEspacoEsquerda) + 'Hora Saida..: ' + Copy( Movimento.FieldByName('saida').AsString, 12, 10 ));
               IrparaL(x+10, Space(nEspacoEsquerda) + 'Marca.......: ' + Movimentomarcamodelo.AsString );
               IrparaL(x+11, Space(nEspacoEsquerda) + 'Cor.........: ' + Movimentocor.AsString );
               IrparaL(x+12, Space(nEspacoEsquerda) + 'Placa.......: ' + Movimentoplaca.AsString );
               IrparaL(x+13, Space(nEspacoEsquerda) + 'Valor Pago..: ' + FloatToStrF( Movimentovalorcobrado.Value, ffCurrency, 8, 2 ));
               IrparaL(x+14, '' );
               IrparaL(x+15, '' );
               IrparaL(x+16, '' );
               IrparaL(x+17, '' );
               IrparaL(x+18, #27#18 );
               IrparaL(x+19, #27#105 );

               Movimento.Edit;
               Movimento.FieldByName('tipoentrada').Value := 'S';
               Movimento.Post;

            end;
         end;
      end;
   end;
   except
      Messagedlg('Erro! Impressora não configurada na porta LPT1 !', MtError, [mbOk],0);
   end;
   CloseFile( Arquivo );
//   ShowMessage( cMensagem );
end;


procedure TfrmMovimento.FormActivate(Sender: TObject);
begin
  inherited;
  Placa.SetFocus;

  TabSheet5.TabVisible := (UsuarioSistema = 'Administrador' );
  TabSheet6.TabVisible := (UsuarioSistema = 'Administrador' );

  EmitirRecibo.Visible := ((PageControl1.ActivePageIndex = 3) or (PageControl1.ActivePageIndex = 4));

end;

procedure TfrmMovimento.FormCreate(Sender: TObject);
begin
  inherited;
  TipoCob.Open;
  TipoVeiculo.Open;
  TipoPagto.Open;
  Datasaida.Caption := DateToStr(Now);
  PanelData.Caption := DateToStr(Now);
  Placas.Open;
  Mensalistas.Open;
  TipoMensalista.Open;
  Veiculos.Open;
  MovimentoM.Open;
  PagtoMensalista.Open;
  Financeiro.Open;
  SomaMensalista.Open;
  TabelaPreco.Open;
  TipoVeiculo2.Open;
  BuscaPlaca.Open;

  cxDateEdit1.Date := StrToDateTime( DateToStr(Now-1) + ' 00:00:00' );
  cxDateEdit2.Date := StrToDateTime( DateToStr(Now) + ' 23:59:59' );

  cxDateEdit3.Date := StrToDateTime( DateToStr(Now-30) + ' 00:00:00' );
  cxDateEdit4.Date := StrToDateTime( DateToStr(Now) + ' 23:59:59' );

  cxDateEdit5.Date := StrToDateTime( DateToStr(Now) + ' 08:00:00' );
  cxDateEdit6.Date := StrToDateTime( DateToStr(Now) + ' 09:00:00' );

  Movimento.ParamByName('datai').Value := cxDateEdit1.Date;
  Movimento.ParamByName('dataf').Value := cxDateEdit2.Date;
  Movimento.Open;

  PlacasNovas.Open;

  ConsultaMovE.Open;
  novaplaca := 'X';
  saidalida := 'N';

  PageControl1.ActivePageIndex := 0;

  cxLookupComboBox6.ItemIndex := 0;
  cxLookupComboBox7.ItemIndex := 0;

  bExcluir.Enabled := ((Movimento.RecordCount > 0) and (UsuarioSistema <> 'Funcionario'));
  bAlterar.Enabled := ((Movimento.RecordCount > 0) and (UsuarioSistema <> 'Funcionario'));

  PanelHora.Caption := TimeToStr(Now);
  PanelData.Caption := DateToStr(Now);

end;

procedure TfrmMovimento.PageControl1Change(Sender: TObject);
begin
  inherited;
  EmitirRecibo.Visible := ((PageControl1.ActivePageIndex = 3) or (PageControl1.ActivePageIndex = 4));
  if (PageControl1.ActivePageIndex = 2) then begin
     DataEntrada.Caption := '';
     HoraEntrada.Caption := '';
     PanelTolerancia.Caption := '';
     PanelPermanencia.Caption := '';
  end;
  if (PageControl1.ActivePageIndex = 4) then begin
     cxButton5Click(Sender);
  end;
  if (PageControl1.ActivePageIndex = 5) then begin
     cxButton13Click(Sender);
  end;
  if (PageControl1.ActivePageIndex = 1) then begin
     cxButton25Click(Sender);
  end;
end;

procedure TfrmMovimento.PagtoMensalistaNewRecord(DataSet: TDataSet);
begin
  inherited;
  PagtoMensalistaidmensalistas.Value := Mensalistasidmensalistas.Value;
  PagtoMensalistaDataPagto.Value := Now;
  PagtoMensalistaValorPago.Value := 0;
  PagtoMensalistaidtipopagto.Value := 2;
  PagtoMensalistaOBS.Value := 'PAGTO DE: ';

  TabelaPreco.ParamByName('tpm').Value := Mensalistastipomensalista.Value;
  TabelaPreco.ParamByName('tc').AsString := 'M';
  TabelaPreco.ParamByName('hora').AsInteger := 0;
  TabelaPreco.Refresh;
  if TabelaPreco.RecordCount > 0 then PagtoMensalistaValorPago.Value := TabelaPrecoValor.Value;

end;

procedure TfrmMovimento.PlacaEnter(Sender: TObject);
begin
  inherited;
  Label22.Visible := False;
  Edit7.Visible := False;
  Label23.Visible := False;
  Edit8.Visible := False;
end;

procedure TfrmMovimento.Timer1Timer(Sender: TObject);
Var difdias: Double;
    dEntrada: TDateTime;
    dSaida: TDateTime;
    dDifer: TDateTime;
    nMinutos, nHoras, nSegundos, nMSec: Word;
    nTotalMinutos: Real;
    nTolerancia: Integer;
begin
  inherited;

  if PageControl1.ActivePageIndex = 0 then begin
     PanelHora.Caption := TimeToStr(Now);
     PanelData.Caption := DateToStr(Now);
  end;
  if PageControl1.ActivePageIndex = 2 then begin
     DataSaida.Caption := DateToStr(Now);
     HoraSaida.Caption := TimeToStr(Now);
     if (saidalida = 'S') then begin

        nTotalHorasTimer := 0;
//        cxCurrencyEdit1.Value := 0;

        if Placastipocobranca.AsString = 'R' then begin
           PanelTolerancia.Caption := frmEstacionamento.Empresa.FieldByName( 'tolerancia' ).AsString + ' minutos';
           nTolerancia := frmEstacionamento.Empresa.FieldByName( 'tolerancia' ).AsInteger;
        end;
        if Placastipocobranca.AsString = 'F' then begin
           PanelTolerancia.Caption := frmEstacionamento.Empresa.FieldByName( 'toleranciaf' ).AsString + ' minutos';
           nTolerancia := frmEstacionamento.Empresa.FieldByName( 'toleranciaf' ).AsInteger;
        end;
        DifDias := DaySpan(StrToDateTime(DataSaida.Caption + ' ' + HoraSaida.Caption), ConsultaMovE.FieldByName('entrada').AsDateTime);
        dDifer := StrToDateTime(DataSaida.Caption + ' ' + HoraSaida.Caption)-ConsultaMovE.FieldByName('entrada').AsDateTime;
        DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
        PanelPermanencia.Caption := IntToStr(Trunc(DifDias)) + ' dias ' + FormatDateTime('hh "horas", nn "minutos e " ss " segundos"',dDifer );

        nTotalMinutos := (DifDias * 1440) + (nHoras*24) + nMinutos; //Converte diferença de datas em minutos
        if (nTotalMinutos <= nTolerancia) then begin
           nHoras := 0; DifDias := 0; nMinutos := nTolerancia;
           dDifer := IncMinute(dDifer, nTolerancia);
           DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
           cxCurrencyEdit1.Value := 0;
           end
        else begin
           DecodeTime( dDifer, nHoras, nMinutos, nSegundos, nMSec );
           if (nMinutos > nTolerancia) then nHoras := nHoras + 1;
           nTotalHorasTimer := (Trunc(DifDias)*24) + nHoras;
           if ((nTotalHorasTimer <> nTotalHoras) or (ConsultaMovE.FieldByName('tipocobranca').AsString <> TipoCobTipoCobranca.AsString)) then begin
              TabelaPreco.ParamByName('tc').Value := TipoCobTipoCobranca.AsString;
              TabelaPreco.ParamByName('tpm').Value := 'A';
              TabelaPreco.ParamByName('hora').Value := nTotalHorasTimer;
              TabelaPreco.Refresh;
              if TabelaPreco.RecordCount > 0 then begin
                 cxCurrencyEdit1.Value := TabelaPrecoValor.Value;
                 if TabelaPrecoAdicional.Value > 0 then begin
                    cxCurrencyEdit1.Value := cxCurrencyEdit1.Value + (((nTotalHorasTimer-TabelaPrecoHorai.Value)+1)*TabelaPrecoAdicional.Value);
                 end;
              end;
              if (TipoCobTipoCobranca.AsString = 'M') then cxCurrencyEdit1.Value := 0;
              if (ConsultaMovE.FieldByName('tipocobranca').AsString <> TipoCobTipoCobranca.AsString) then begin
                  ConsultaMovE.Edit;
                  if (TipoCobTipoCobranca.AsString <> 'M') then
                     ConsultaMovE.FieldByName('tipocobranca').AsString := TipoCobTipoCobranca.AsString;
                  ConsultaMovE.Post;
              end;
           end;
        end;
     end;
  end;
end;

end.
