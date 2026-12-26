unit ufrmEmpresas;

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
  TfrmEmpresas = class(TfrmPadraoMan)
    TPadraoidempresa: TFDAutoIncField;
    TPadraorazaosocial: TStringField;
    TPadraofantasia: TStringField;
    TPadraotolerancia: TIntegerField;
    TPadraocnpj: TStringField;
    TPadraoendereco: TStringField;
    TPadraomensagemreciboent: TStringField;
    cxGrid1DBTableView1idempresa: TcxGridDBColumn;
    cxGrid1DBTableView1razaosocial: TcxGridDBColumn;
    cxGrid1DBTableView1fantasia: TcxGridDBColumn;
    cxGrid1DBTableView1tolerancia: TcxGridDBColumn;
    cxGrid1DBTableView1cnpj: TcxGridDBColumn;
    cxGrid1DBTableView1endereco: TcxGridDBColumn;
    cxGrid1DBTableView1mensagemreciboent: TcxGridDBColumn;
    cxDBTextEdit1: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    TPadraotelefone: TStringField;
    Label8: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    TPadraoemitenaimpressora: TStringField;
    cxDBCheckBox1: TcxDBCheckBox;
    Label9: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    TPadraotoleranciaf: TIntegerField;
    TPadraoiniciorecibo: TStringField;
    Label10: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    TPadraoimagemcarros: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEmpresas: TfrmEmpresas;

implementation

{$R *.dfm}

end.
