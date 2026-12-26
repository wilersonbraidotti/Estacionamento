unit ufrmMensalistas;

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
  cxCalendar;

type
  TfrmMensalistas = class(TfrmPadraoMan)
    TPadraoidmensalistas: TFDAutoIncField;
    TPadraonome: TStringField;
    TPadraotelefone: TStringField;
    TPadraotag: TStringField;
    TPadraotipomensalista: TStringField;
    TPadraodatacadastro: TDateField;
    TPadraodiacobranca: TIntegerField;
    TPadraodatadesistencia: TDateField;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxGrid1DBTableView1idmensalistas: TcxGridDBColumn;
    cxGrid1DBTableView1nome: TcxGridDBColumn;
    cxGrid1DBTableView1telefone: TcxGridDBColumn;
    cxGrid1DBTableView1tag: TcxGridDBColumn;
    cxGrid1DBTableView1tipomensalista: TcxGridDBColumn;
    cxGrid1DBTableView1datacadastro: TcxGridDBColumn;
    cxGrid1DBTableView1diacobranca: TcxGridDBColumn;
    cxGrid1DBTableView1datadesistencia: TcxGridDBColumn;
    cxGrid1DBTableView1proxvencimento: TcxGridDBColumn;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label4: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label5: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label6: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label7: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label9: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    DSTipoCob: TDataSource;
    TipoCob: TFDQuery;
    TipoCobtipomensalista: TStringField;
    TipoCobdescricao: TStringField;
    TPadraotipocobranca: TStringField;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Veiculos: TFDQuery;
    DSVeiculos: TDataSource;
    cxGridDBTableView2placa: TcxGridDBColumn;
    cxGridDBTableView2marcamodelo: TcxGridDBColumn;
    cxGridDBTableView2cor: TcxGridDBColumn;
    cxGridDBTableView2tipoveiculo: TcxGridDBColumn;
    cxButton14: TcxButton;
    cxButton15: TcxButton;
    cxButton16: TcxButton;
    PanelPlacas: TPanel;
    cxButton17: TcxButton;
    cxButton18: TcxButton;
    Label8: TLabel;
    Label10: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label12: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    DSTipoVeiculo: TDataSource;
    TipoVeiculo: TFDQuery;
    TipoVeiculoidtipoveiculo: TFDAutoIncField;
    TipoVeiculotipoveiculo: TStringField;
    TipoVeiculodescricao: TStringField;
    cxDBTextEdit7: TcxDBMaskEdit;
    Veiculosplaca: TStringField;
    Veiculosmarcamodelo: TStringField;
    Veiculoscor: TStringField;
    Veiculosidplaca: TFDAutoIncField;
    Veiculostipoveiculo: TStringField;
    Veiculostipocobranca: TStringField;
    Veiculosidmensalistas: TIntegerField;
    Veiculosidtipoveiculo: TIntegerField;
    BuscaPlaca: TFDQuery;
    BuscaPlacaidplaca: TFDAutoIncField;
    BuscaPlacaplaca: TStringField;
    BuscaPlacatipocobranca: TStringField;
    BuscaPlacamarcamodelo: TStringField;
    BuscaPlacacor: TStringField;
    BuscaPlacaidmensalistas: TIntegerField;
    BuscaPlacaidtipoveiculo: TIntegerField;
    cxButton19: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure cxButton17Click(Sender: TObject);
    procedure cxButton18Click(Sender: TObject);
    procedure cxButton14Click(Sender: TObject);
    procedure cxButton15Click(Sender: TObject);
    procedure cxButton16Click(Sender: TObject);
    procedure DSPadraoStateChange(Sender: TObject);
    procedure VeiculosNewRecord(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
    procedure cxDBTextEdit7Exit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButton19Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMensalistas: TfrmMensalistas;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmMensalistas.cxButton14Click(Sender: TObject);
begin
  inherited;
  cxDBTextEdit7.Enabled := True;
  PanelPlacas.Visible := True;
  Veiculos.Append;
  cxDBTextEdit7.SetFocus;
end;

procedure TfrmMensalistas.cxButton15Click(Sender: TObject);
begin
  inherited;
  cxDBTextEdit7.Enabled := False;
  PanelPlacas.Visible := True;
  Veiculos.Edit;
  cxDBTextEdit8.SetFocus;
end;

procedure TfrmMensalistas.cxButton16Click(Sender: TObject);
begin
//  inherited;
  if MessageDlg( 'Deseja realmente excluir a placa ' + VeiculosPlaca.AsString + ' ? ', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
     Veiculos.Edit;
     Veiculos.FieldByName('idmensalistas').AsInteger := 0;
     Veiculos.FieldByName('tipocobranca').Value := 'R';
     Veiculos.Post;
  end;
  Veiculos.Refresh;
  TPadrao.Refresh;
end;

procedure TfrmMensalistas.cxButton17Click(Sender: TObject);
begin
  inherited;
  if (VeiculosCor.AsString = '') then begin
     ShowMessage( 'Cor não pode estar em branco' );
     cxDBTextEdit9.SetFocus;
  end;
  if (VeiculosMarcaModelo.AsString = '') then begin
     ShowMessage( 'Marca/Modelo não pode estar em branco' );
     cxDBTextEdit8.SetFocus;
  end;
  Veiculos.Post;
  PanelPlacas.Visible := False;
  Veiculos.Refresh;
  TPadrao.Refresh;
end;

procedure TfrmMensalistas.cxButton18Click(Sender: TObject);
begin
  inherited;
  Veiculos.Cancel;
  PanelPlacas.Visible := False;
  Veiculos.Refresh;
  TPadrao.Refresh;
end;

procedure TfrmMensalistas.cxButton19Click(Sender: TObject);
begin
  inherited;
  if MessageDlg( 'Deseja transformar este mensalista em rotativo ? As placas serão excluidas do cadastro dele. Confirma ?', mtInformation, [mbNo,mbYes], 0 ) = mrYes then begin
     Veiculos.First;
     while not Veiculos.Eof do begin
        Veiculos.Edit;
        Veiculos.FieldByName('idmensalistas').AsInteger := 0;
        Veiculos.FieldByName('tipocobranca').Value := 'R';
        Veiculos.Post;
        Veiculos.Refresh;
     end;
     TPadrao.Edit;
     TPadraodatadesistencia.Value := Now;
     TPadrao.Post;
     TPadrao.Refresh;
  end;
end;

procedure TfrmMensalistas.cxDBTextEdit7Exit(Sender: TObject);
Var cPlaca: String;
begin
  inherited;
  if (DSVeiculos.State = dsInsert) then begin
     cPlaca := Veiculosplaca.AsString;
     BuscaPlaca.ParamByName('cplaca').AsString := cPlaca;
     BuscaPlaca.Open;
     if BuscaPlaca.RecordCount > 0 then begin
        Veiculos.Cancel;
        PanelPlacas.Visible := False;
        if MessageDlg( 'Esta placa já está cadastrada deseja associar a este mensalista ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
           BuscaPlaca.Edit;
           BuscaPlaca.FieldByName('idmensalistas').Value := TPadraoidmensalistas.Value;
           BuscaPlaca.FieldByName('TipoCobranca').Value := 'M';
           BuscaPlaca.Post;
           TPadrao.Refresh;
           Veiculos.Refresh;
        end;
     end;
     BuscaPlaca.Close;
  end;
end;

procedure TfrmMensalistas.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  cxButton15.Visible := (Veiculos.RecordCount > 0);
  cxButton16.Visible := (Veiculos.RecordCount > 0);
  cxButton19.Visible := (Veiculos.RecordCount > 0);
  cxButton9.Enabled := ((TPadrao.RecordCount > 0) and (UsuarioSistema = 'Administrador'));
  //  cxButton16.Visible := ((Veiculos.RecordCount > 0) and (UsuarioSistema = 'Administrador'));
end;

procedure TfrmMensalistas.DSPadraoStateChange(Sender: TObject);
begin
  inherited;
  cxButton14.Visible := (DSPadrao.State <> dsInsert);
  cxGrid2.Visible := (DSPadrao.State <> dsInsert);
  cxButton15.Visible := ((Veiculos.RecordCount > 0) and (DSPadrao.State <> dsInsert));
  cxButton16.Visible := ((Veiculos.RecordCount > 0) and (DSPadrao.State <> dsInsert));
  cxButton19.Visible := (Veiculos.RecordCount > 0);
end;

procedure TfrmMensalistas.FormActivate(Sender: TObject);
begin
  inherited;
  cxButton15.Visible := (Veiculos.RecordCount > 0);
  cxButton16.Visible := (Veiculos.RecordCount > 0);
  cxButton9.Enabled := ((TPadrao.RecordCount > 0) and (UsuarioSistema = 'Administrador'));
  cxButton19.Visible := (Veiculos.RecordCount > 0);
end;

procedure TfrmMensalistas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Veiculos.Refresh;
  inherited;
end;

procedure TfrmMensalistas.FormCreate(Sender: TObject);
begin
  inherited;
  TipoCob.Open;
  Veiculos.Open;
  TipoVeiculo.Open;
end;

procedure TfrmMensalistas.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadraodataCadastro.Value := Date;
  TPadraotipomensalista.Value := 'C';
end;

procedure TfrmMensalistas.VeiculosNewRecord(DataSet: TDataSet);
begin
  inherited;
  Veiculosidmensalistas.Value := TPadraoidmensalistas.Value;
  VeiculosTipoCobranca.Value := 'M';
  Veiculosidtipoveiculo.Value := 1;
end;

end.
