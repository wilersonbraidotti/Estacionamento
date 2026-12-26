unit uprincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Menus, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxStatusBar, cxScrollBox,
  dxGDIPlusClasses, Vcl.ExtCtrls, cxContainer, cxEdit, cxImage, dxSkinsCore,
  dxSkinLiquidSky, dxSkinOffice2007Blue, dxSkinOffice2010Blue,
  dxSkinSevenClassic, dxSkinsdxStatusBarPainter, Vcl.ImgList, cxClasses,
  cxLocalization, dxSkinsdxNavBarPainter, dxNavBar, dxSkinsForm, Vcl.AppEvnts,
  FireDAC.UI.Intf, FireDAC.Stan.Intf, FireDAC.Comp.UI,
  dxScreenTip, dxCustomHint, cxHint, cxMaskEdit, cxTextEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxButtons, cxMRUEdit, cxDBEdit,
  Vcl.DBCtrls, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxCurrencyEdit, Vcl.ComCtrls, dxCore, cxDateUtils, cxCalendar;

type
  TfrmEstacionamento = class(TForm)
    MainMenu1: TMainMenu;
    Cadastros2: TMenuItem;
    MenuEmpresa: TMenuItem;
    Mensalistas: TMenuItem;
    MPlacas: TMenuItem;
    TipoVeiculo: TMenuItem;
    TipoPagto: TMenuItem;
    TabelaPreco: TMenuItem;
    Movimento: TMenuItem;
    N4: TMenuItem;
    Ferramentas1: TMenuItem;
    Calculadora1: TMenuItem;
    ConfigurarImpressora1: TMenuItem;
    dxStatusBar1: TdxStatusBar;
    dxStatusBar1Container3: TdxStatusBarContainerControl;
    ListaImagens: TImageList;
    cxLocalizer1: TcxLocalizer;
    Panel1: TPanel;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button13: TButton;
    Button15: TButton;
    Janelas1: TMenuItem;
    N9: TMenuItem;
    ApplicationEvents1: TApplicationEvents;
    Shape1: TShape;
    PrinterSetupDialog1: TPrinterSetupDialog;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    N12: TMenuItem;
    DSEmpresa: TDataSource;
    Empresa: TFDQuery;
    Usuarioscodigousuario: TFDAutoIncField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Image1: TImage;
    Button14: TButton;
    N2: TMenuItem;
    DSAcessos: TDataSource;
    Acessos: TFDQuery;
    AcessosCODIGOUSUARIO: TIntegerField;
    AcessosCODIGOTAG: TIntegerField;
    AcessosACESSAR: TStringField;
    AcessosINCLUIR: TStringField;
    AcessosALTERAR: TStringField;
    AcessosEXCLUIR: TStringField;
    AcessosTag: TFDQuery;
    AcessosTagCODIGOUSUARIO: TIntegerField;
    AcessosTagCODIGOTAG: TIntegerField;
    AcessosTagACESSAR: TStringField;
    AcessosTagINCLUIR: TStringField;
    AcessosTagALTERAR: TStringField;
    AcessosTagEXCLUIR: TStringField;
    Empresaidempresa: TFDAutoIncField;
    Empresarazaosocial: TStringField;
    Empresafantasia: TStringField;
    Empresatolerancia: TIntegerField;
    Empresacnpj: TStringField;
    Empresaendereco: TStringField;
    Empresamensagemreciboent: TStringField;
    Empresatelefone: TStringField;
    Empresaemitenaimpressora: TStringField;
    Panel2: TPanel;
    Label2: TLabel;
    cxMaskEdit1: TcxMaskEdit;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    nada: TMenuItem;
    rocarUsurio1: TMenuItem;
    Button5: TButton;
    Empresatoleranciaf: TIntegerField;
    Empresainiciorecibo: TStringField;
    Button6: TButton;
    PanelPreco: TPanel;
    cxButton5: TcxButton;
    cxButton6: TcxButton;
    Label1: TLabel;
    Label3: TLabel;
    Avulso: TcxCurrencyEdit;
    Label4: TLabel;
    Demais: TcxCurrencyEdit;
    Label5: TLabel;
    Valor12h: TcxCurrencyEdit;
    Label6: TLabel;
    AvulsoF: TcxCurrencyEdit;
    Label7: TLabel;
    MCarro: TcxCurrencyEdit;
    Label8: TLabel;
    MMoto: TcxCurrencyEdit;
    DSTabela: TDataSource;
    Tabela: TFDQuery;
    Tabelaidtabelapreco: TFDAutoIncField;
    Tabelatipocobranca: TStringField;
    Tabelahorai: TIntegerField;
    Tabelahoraf: TIntegerField;
    Tabelavalor: TBCDField;
    Tabelaadicional: TBCDField;
    Tabelatolerancia: TIntegerField;
    Tabelatipomensalista: TStringField;
    Atualiza: TFDQuery;
    FDAutoIncField1: TFDAutoIncField;
    StringField1: TStringField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    IntegerField3: TIntegerField;
    StringField2: TStringField;
    Marca: TButton;
    Modelo: TButton;
    Cor: TButton;
    N1: TMenuItem;
    Marca1: TMenuItem;
    Modelo1: TMenuItem;
    Cor1: TMenuItem;
    Empresaimagemcarros: TStringField;
    Button7: TButton;
    PanelLimpeza: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    cxButton7: TcxButton;
    cxButton8: TcxButton;
    cxDataLimpeza: TcxDateEdit;
    InsereHistorico: TFDQuery;
    ApagaHistorico: TFDQuery;
    procedure Calculadora1Click(Sender: TObject);
    procedure ConfigurarImpressora1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBLookupComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure AtualizaAcessos(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ApplicationEvents1Exception(Sender: TObject; E: Exception);
    procedure Janelas1DrawItem(Sender: TObject; ACanvas: TCanvas; ARect: TRect; Selected: Boolean);
    procedure MenuEmpresaClick(Sender: TObject);
    procedure TipoPagtoClick(Sender: TObject);
    procedure TipoVeiculoClick(Sender: TObject);
    procedure MPlacasClick(Sender: TObject);
    procedure MensalistasClick(Sender: TObject);
    procedure TabelaPrecoClick(Sender: TObject);
    procedure MovimentoClick(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure rocarUsurio1Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cxButton6Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure MarcaClick(Sender: TObject);
    procedure ModeloClick(Sender: TObject);
    procedure CorClick(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure cxButton8Click(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEstacionamento: TfrmEstacionamento;
  UsuarioSistema: String;
  CodigoUsuarioSistema: Integer;
  EncerraMDI: Integer;
  BDados: String;

implementation

{$R *.dfm}

uses uDM, ufrmEmpresas, ufrmTipoPagto, ufrmTipoVeiculo, ufrmPlacas, ufrmMensalistas, ufrmTabelaPreco, ufrmMovimento,
  ufrmMarcas, ufrmModelo, ufrmCor;

procedure TfrmEstacionamento.MensalistasClick(Sender: TObject);
begin
  if Application.FindComponent('frmMensalistas') = nil then
     frmMensalistas := TfrmMensalistas.Create(Application)
  else frmMensalistas.Show;
end;

procedure TfrmEstacionamento.MenuEmpresaClick(Sender: TObject);
begin
  if Application.FindComponent('frmEmpresas') = nil then
     frmEmpresas := TfrmEmpresas.Create(Application)
  else frmEmpresas.Show;

end;

procedure TfrmEstacionamento.MovimentoClick(Sender: TObject);
begin
  if Application.FindComponent('frmMovimento') = nil then
     frmMovimento := TfrmMovimento.Create(Application)
  else frmMovimento.Show;
  frmMovimento.PanelData.Caption := DateToStr(Now);
end;

procedure TfrmEstacionamento.MPlacasClick(Sender: TObject);
begin
  if Application.FindComponent('frmPlacas') = nil then
     frmPlacas := TfrmPlacas.Create(Application)
  else frmPlacas.Show;
end;

procedure TfrmEstacionamento.rocarUsurio1Click(Sender: TObject);
var X : Byte;
begin
       EncerraMDI := 1;
       if MDIChildCount > 0 then
          for X := 0 to Pred(MDIChildCount) do MDIChildren[X].Close;
       EncerraMDI := 0;

       Panel2.Visible := True;
       Panel1.Visible := False;

       Cadastros2.Enabled := False;
       Ferramentas1.Enabled := False;
       Janelas1.Enabled := False;

       Label2.Visible := False;
       cxMaskEdit1.Visible := False;

end;

procedure TfrmEstacionamento.TabelaPrecoClick(Sender: TObject);
begin
  if Application.FindComponent('frmTabelaPreco') = nil then
     frmTabelaPreco := TfrmTabelaPreco.Create(Application)
  else frmTabelaPreco.Show;
end;

procedure TfrmEstacionamento.TipoPagtoClick(Sender: TObject);
begin
  if Application.FindComponent('frmTipoPagto') = nil then
     frmTipoPagto := TfrmTipoPagto.Create(Application)
  else frmTipoPagto.Show;

end;

procedure TfrmEstacionamento.TipoVeiculoClick(Sender: TObject);
begin
  if Application.FindComponent('frmTipoVeiculo') = nil then
     frmTipoVeiculo := TfrmTipoVeiculo.Create(Application)
  else frmTipoVeiculo.Show;

end;

procedure TfrmEstacionamento.ApplicationEvents1Exception(Sender: TObject;
  E: Exception);
var cTexto: String;
begin

  cTexto := 'Data/Hora: ' + DateTimeToStr(Now);
  cTexto := cTexto + ' ' + 'Mensagem........: ' + E.Message;
  cTexto := cTexto + ' ' + 'Classe Exceção..: ' + E.ClassName;
  cTexto := cTexto + ' ' + 'Formulário......: ' + Screen.ActiveForm.Name;
  cTexto := cTexto + ' ' + 'Unit............: ' + Sender.UnitName;
  cTexto := cTexto + ' ' + 'Controle Visual.: ' + Screen.ActiveControl.Name;
  cTexto := cTexto + ' ' + 'Usuário.........: ' + Usuarios.FieldByName('NOME').AsString;

  ShowMessage( cTexto );

end;

procedure TfrmEstacionamento.Calculadora1Click(Sender: TObject);
begin
   WinExec( 'C:\WINDOWS\SYSTEM32\CALC.EXE', 0 );

end;

procedure TfrmEstacionamento.ConfigurarImpressora1Click(Sender: TObject);
begin
 PrinterSetupDialog1.Execute;
end;

procedure TfrmEstacionamento.cxButton1Click(Sender: TObject);
begin
   Caption := 'CLICK ESTACIONAMENTO - Usuário: Funcionários';
   dxStatusBar1.Panels[0].Text := 'Usuário logado: Funcionários';
   if (cxMaskEdit1.Text = 'Click0000' ) then begin

       Caption := 'CLICK ESTACIONAMENTO - Usuário: Administrador';
       dxStatusBar1.Panels[0].Text := 'Usuário logado: Administrador';

       UsuarioSistema := 'Administrador';

       Panel2.Visible := False;
       Panel1.Visible := True;

       Cadastros2.Enabled := True;
       Ferramentas1.Enabled := True;
       Janelas1.Enabled := True;

       Button15.Enabled := True;
       Button2.Enabled := True;
       Button3.Enabled := True;
       Button4.Enabled := True;
       Button14.Enabled := True;
       Marca.Enabled := True;
       Modelo.Enabled := True;
       Cor.Enabled := True;

       cxMaskEdit1.Clear;

       Button1.SetFocus;

      end
   else begin
       ShowMessage( 'Senha Incorreta !!! Tente novamente' );
       cxMaskEdit1.SetFocus;
   end;
end;

procedure TfrmEstacionamento.cxButton2Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmEstacionamento.cxButton3Click(Sender: TObject);
begin
   Caption := 'CLICK ESTACIONAMENTO - Usuário: Funcionários';
   dxStatusBar1.Panels[0].Text := 'Usuário logado: Funcionários';

   UsuarioSistema := 'Funcionario';

   Cadastros2.Enabled := False;
   Ferramentas1.Enabled := True;
   Janelas1.Enabled := True;

   Button15.Enabled := True;
   Mplacas.Enabled := True;

   Button2.Enabled := False;
   Button3.Enabled := False;
   Button4.Enabled := False;
   Button14.Enabled := False;
   Button6.Visible := False;
   Marca.Enabled := False;
   Modelo.Enabled := False;
   Cor.Enabled := False;

   Panel2.Visible := False;
   Panel1.Visible := True;

end;

procedure TfrmEstacionamento.cxButton4Click(Sender: TObject);
begin
   Label2.Visible := True;
   Button6.Visible := True;
   Button7.Visible := True;
   cxMaskEdit1.Visible := True;
   cxMaskEdit1.SetFocus;
end;

procedure TfrmEstacionamento.cxButton5Click(Sender: TObject);
Var nSeq: Integer;
    nDifHoras: Integer;
begin
   if MessageDlg( 'Tem Certeza absoluta da Alteração dos Preços ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
      // Alterar o preços do sistema

      ////////////////// MENSALISTAS ////////////////////////
      // Atualiza Valor de Mensalistas Carro
      Atualiza.ParamByName('TC').Value := 'M';
      Atualiza.ParamByName('TM').Value := 'C';
      Atualiza.ParamByName('HORAI').Value := 0;
      Atualiza.ParamByName('VALOR').Value := MCarro.Value;
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      // Atualiza Valor de Mensalistas Moto
      Atualiza.ParamByName('TC').Value := 'M';
      Atualiza.ParamByName('TM').Value := 'M';
      Atualiza.ParamByName('HORAI').Value := 0;
      Atualiza.ParamByName('VALOR').Value := MMoto.Value;
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      // Atualiza Valor de Mensalistas Ambos
      Atualiza.ParamByName('TC').Value := 'M';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 0;
      Atualiza.ParamByName('VALOR').Value := MCarro.Value;
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      ////////////////// FUNCIONARIOS ////////////////////////
      // Atualiza Valor de Funcionarios Hora 1
      Atualiza.ParamByName('TC').Value := 'F';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 1;
      Atualiza.ParamByName('VALOR').Value := Avulso.Value;
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      // Atualiza Valor de Funcionarios Hora 2
      Atualiza.ParamByName('TC').Value := 'F';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 2;
      Atualiza.ParamByName('VALOR').Value := (Avulso.Value + Demais.Value);
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      // Atualiza Valor de Funcionarios Hora 3
      Atualiza.ParamByName('TC').Value := 'F';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 3;
      Atualiza.ParamByName('VALOR').Value := AvulsoF.Value;
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      // Atualiza Valor de Funcionarios Hora 13
      Atualiza.ParamByName('TC').Value := 'F';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 13;
      Atualiza.ParamByName('VALOR').Value := AvulsoF.Value;
      Atualiza.ParamByName('ADIC').Value := Demais.Value;
      Atualiza.ExecSQL;

      ////////////////// ROTATIVO ///////////////////////////
      // Atualiza Valor de Rotativo Hora 1
      Atualiza.ParamByName('TC').Value := 'R';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 1;
      Atualiza.ParamByName('VALOR').Value := Avulso.Value;
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      // Atualiza Valor de Rotativo Hora 2
      Atualiza.ParamByName('TC').Value := 'R';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 2;
      Atualiza.ParamByName('VALOR').Value := Avulso.Value;
      Atualiza.ParamByName('ADIC').Value := Demais.Value;
      Atualiza.ExecSQL;

      // Atualiza Valor de Rotativo Hora 6
      Atualiza.ParamByName('TC').Value := 'R';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 6;
      Atualiza.ParamByName('VALOR').Value := Valor12h.Value;
      Atualiza.ParamByName('ADIC').Value := 0;
      Atualiza.ExecSQL;

      // Atualiza Valor de Rotativo Hora 13
      Atualiza.ParamByName('TC').Value := 'R';
      Atualiza.ParamByName('TM').Value := 'A';
      Atualiza.ParamByName('HORAI').Value := 13;
      Atualiza.ParamByName('VALOR').Value := Valor12h.Value;
      Atualiza.ParamByName('ADIC').Value := Demais.Value;
      Atualiza.ExecSQL;

      nSeq := 2;
      Tabela.Open;
      Tabela.First;
      while not Tabela.Eof do Begin
         nDifHoras := (Tabela.FieldByName('HORAF').AsInteger - Tabela.FieldByName('HORAI').AsInteger);
         if (nDifHoras = 4) then begin
            Tabela.Edit;
            Tabela.FieldByName('VALOR').Value := (Valor12h.Value * nSeq);
            Tabela.FieldByName('ADICIONAL').Value := 0;
            Tabela.Post;
         end;
         if (nDifHoras = 6) then begin
            Tabela.Edit;
            Tabela.FieldByName('VALOR').Value := (Valor12h.Value * nSeq);
            Tabela.FieldByName('ADICIONAL').Value := Demais.Value;
            Tabela.Post;
            nSeq := nSeq + 1;
         end;
         Tabela.Next;
      End;
      Tabela.Refresh;
      Tabela.Close;

      ShowMessage( 'Preços Foram Alterados !!!' );
   end;
end;

procedure TfrmEstacionamento.cxButton6Click(Sender: TObject);
begin
   PanelPreco.Visible := False;
end;

procedure TfrmEstacionamento.cxButton7Click(Sender: TObject);
begin
  // Apagar os dados
  InsereHistorico.ParamByName('DATAI').Value := cxDataLimpeza.Date;
  InsereHistorico.ExecSQL;

  ApagaHistorico.ParamByName('DATAI').Value := cxDataLimpeza.Date;
  ApagaHistorico.ExecSQL;

  PanelLimpeza.Visible := False;

  ShowMessage( 'Dados foram excluidos!' );

end;

procedure TfrmEstacionamento.cxButton8Click(Sender: TObject);
begin
PanelLimpeza.Visible := False;
end;

procedure TfrmEstacionamento.DBLookupComboBox1KeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
           end;
  end;
end;

procedure TfrmEstacionamento.FormActivate(Sender: TObject);
begin
   EncerraMDI := 0;
end;

procedure TfrmEstacionamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if MessageDlg( 'Deseja Encerrar o Sistema ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then
      Action := caFree
   else Action := caNone;
end;

procedure TfrmEstacionamento.FormCreate(Sender: TObject);
var cParam: String;
    i: integer;
begin

   for i := 0 to ParamCount do
   begin
     cParam := LowerCase(ParamStr(i));
     DM.FDCon.ConnectionDefName := 'ESTACIONAMENTO';
   end;

   if not DM.FDCon.Connected then
      DM.FDCon.Connected := True;

//   Usuarios.Open;
//   Panel1.Visible := False;

   Cadastros2.Enabled := False;
   Ferramentas1.Enabled := False;
   Janelas1.Enabled := False;

   Panel1.Visible := False;
   Button6.Visible := False;
   Button7.Visible := False;

   Empresa.Open;

//   Acessos.Open;

//   Screen.MenuFont.Size := 11;

  WinExec('cmd.exe /c "C:\mapear\mapear.bat"',SW_SHOW);

end;

procedure TfrmEstacionamento.FormKeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
            if not ((ActiveControl is TCustomListBox)) then begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
             end;
          end;
  end;

end;

procedure TfrmEstacionamento.Janelas1DrawItem(Sender: TObject; ACanvas: TCanvas; ARect: TRect; Selected: Boolean);
begin
   ACanvas.Font.Size := 11;
   ACanvas.Font.Style := [fsbold];
   ACanvas.TextOut(ARect.Left,ARect.Top,'  Janelas  ');
   ACanvas.Refresh;
end;

procedure TfrmEstacionamento.AtualizaAcessos(Sender: TObject);
Var I: Integer;
    Temp: TComponent;
begin
       Acessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('CODIGOUSUARIO').Value;
       Acessos.Refresh;
       Acessos.First;
       While not Acessos.Eof do Begin
          for I := ComponentCount - 1 downto 0 do
          begin
             Temp := Components[I];
             if (Temp.Tag = Acessos.FieldByName( 'CODIGOTAG' ).AsInteger) then Begin
                if (Temp is TMenuItem) then Begin
                   (Temp as TMenuItem).Enabled := (Acessos.FieldByName( 'ACESSAR' ).AsString = 'S');
                    Break;
                end;
             end;
          end;
          for I := 0 to pred(Panel1.ControlCount) do
          begin
             Temp := Panel1.Controls[I];
             if (Temp.Tag = Acessos.FieldByName( 'CODIGOTAG' ).AsInteger) then Begin
                if (Temp is TButton) then Begin
                   (Temp as TButton).Enabled := (Acessos.FieldByName( 'ACESSAR' ).AsString = 'S');
                    Break;
                end;
             end;
          end;
          Acessos.Next;
       end;
       Acessos.First;
end;


procedure TfrmEstacionamento.Button6Click(Sender: TObject);
begin
   PanelPreco.Visible := True;

   Avulso.Value := 7;
   AvulsoF.Value := 13;
   Demais.Value := 3;
   Valor12h.Value := 18;
   Mcarro.Value := 120;
   MMoto.Value := 100;

   Avulso.SetFocus;
end;

procedure TfrmEstacionamento.Button7Click(Sender: TObject);
begin
   PanelLimpeza.Visible := True;
   cxDataLimpeza.Date := Now - 365;
end;

procedure TfrmEstacionamento.MarcaClick(Sender: TObject);
begin
  if Application.FindComponent('frmMarca') = nil then
     frmMarca := TfrmMarca.Create(Application)
  else frmMarca.Show;
end;

procedure TfrmEstacionamento.ModeloClick(Sender: TObject);
begin
  if Application.FindComponent('frmModelo') = nil then
     frmModelo := TfrmModelo.Create(Application)
  else frmModelo.Show;
end;

procedure TfrmEstacionamento.CorClick(Sender: TObject);
begin
  if Application.FindComponent('frmCor') = nil then
     frmCor := TfrmCor.Create(Application)
  else frmCor.Show;
end;

end.
