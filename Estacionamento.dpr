program Estacionamento;

uses
  Vcl.Forms,
  uprincipal in 'uprincipal.pas' {frmEstacionamento},
  uDM in 'uDM.pas' {DM: TDataModule},
  ufrmPadraoMan in 'ufrmPadraoMan.pas' {frmPadraoMan},
  ufrmEmpresas in 'ufrmEmpresas.pas' {frmEmpresas},
  ufrmTipoPagto in 'ufrmTipoPagto.pas' {frmTipoPagto},
  ufrmTipoVeiculo in 'ufrmTipoVeiculo.pas' {frmTipoVeiculo},
  ufrmPlacas in 'ufrmPlacas.pas' {frmPlacas},
  ufrmMensalistas in 'ufrmMensalistas.pas' {frmMensalistas},
  ufrmTabelaPreco in 'ufrmTabelaPreco.pas' {frmTabelaPreco},
  ufrmPadrao in 'ufrmPadrao.pas' {frmPadrao},
  ufrmMovimento in 'ufrmMovimento.pas' {frmMovimento},
  ufrmMarcas in 'ufrmMarcas.pas' {frmMarca},
  ufrmModelo in 'ufrmModelo.pas' {frmModelo},
  ufrmCor in 'ufrmCor.pas' {frmCor};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfrmEstacionamento, frmEstacionamento);
  Application.Run;
end.
