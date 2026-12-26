inherited frmEmpresas: TfrmEmpresas
  Caption = 'Cadastro de Empresas'
  ClientHeight = 615
  ClientWidth = 989
  ExplicitWidth = 1005
  ExplicitHeight = 654
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 989
    ExplicitWidth = 989
    inherited cxButton5: TcxButton
      Enabled = False
    end
    inherited cxButton9: TcxButton
      Enabled = False
    end
  end
  inherited PageControl1: TPageControl
    Width = 989
    Height = 552
    ActivePage = TabSheet1
    ExplicitWidth = 989
    ExplicitHeight = 552
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 981
      ExplicitHeight = 521
      object Label1: TLabel [0]
        Left = 122
        Top = 32
        Width = 48
        Height = 18
        Caption = 'C'#243'digo:'
      end
      object Label2: TLabel [1]
        Left = 85
        Top = 64
        Width = 85
        Height = 18
        Caption = 'Raz'#227'o Social:'
      end
      object Label3: TLabel [2]
        Left = 111
        Top = 96
        Width = 59
        Height = 18
        Caption = 'Fantasia:'
      end
      object Label4: TLabel [3]
        Left = 105
        Top = 128
        Width = 65
        Height = 18
        Caption = 'Endere'#231'o:'
      end
      object Label5: TLabel [4]
        Left = 132
        Top = 160
        Width = 38
        Height = 18
        Caption = 'CNPJ:'
      end
      object Label6: TLabel [5]
        Left = 46
        Top = 224
        Width = 124
        Height = 18
        Caption = 'Mensagem Recibo:'
      end
      object Label7: TLabel [6]
        Left = 41
        Top = 256
        Width = 129
        Height = 18
        Caption = 'Toler'#226'ncia Rotativo:'
      end
      object Label8: TLabel [7]
        Left = 108
        Top = 192
        Width = 62
        Height = 18
        Caption = 'Telefone:'
      end
      object Label9: TLabel [8]
        Left = 64
        Top = 320
        Width = 106
        Height = 18
        Caption = '1a Linha Recibo:'
        Visible = False
      end
      object Label10: TLabel [9]
        Left = 22
        Top = 288
        Width = 148
        Height = 18
        Caption = 'Toler'#226'ncia Funcion'#225'rio:'
      end
      object Label11: TLabel [10]
        Left = 59
        Top = 356
        Width = 110
        Height = 18
        Caption = 'Imagens Carros:'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 823
        Top = 221
        ExplicitLeft = 823
        ExplicitTop = 221
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 672
        Top = 221
        ExplicitLeft = 672
        ExplicitTop = 221
        ExplicitHeight = 26
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 183
        Top = 29
        DataBinding.DataField = 'idempresa'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 61
        DataBinding.DataField = 'razaosocial'
        DataBinding.DataSource = DSPadrao
        TabOrder = 3
        Width = 378
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 93
        DataBinding.DataField = 'fantasia'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 378
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 125
        DataBinding.DataField = 'endereco'
        DataBinding.DataSource = DSPadrao
        TabOrder = 5
        Width = 378
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 157
        DataBinding.DataField = 'cnpj'
        DataBinding.DataSource = DSPadrao
        TabOrder = 6
        Width = 378
      end
      object cxDBTextEdit7: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 221
        DataBinding.DataField = 'mensagemreciboent'
        DataBinding.DataSource = DSPadrao
        TabOrder = 8
        Width = 378
      end
      object cxDBTextEdit8: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 253
        DataBinding.DataField = 'tolerancia'
        DataBinding.DataSource = DSPadrao
        TabOrder = 9
        Width = 42
      end
      object cxDBTextEdit9: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 189
        DataBinding.DataField = 'telefone'
        DataBinding.DataSource = DSPadrao
        TabOrder = 7
        Width = 378
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 248
        Top = 254
        Caption = 'Emitir Recibo na Impressora'
        DataBinding.DataField = 'emitenaimpressora'
        DataBinding.DataSource = DSPadrao
        Properties.ValueChecked = 'S'
        Properties.ValueUnchecked = 'N'
        TabOrder = 10
        Width = 241
      end
      object cxDBTextEdit10: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 317
        DataBinding.DataField = 'iniciorecibo'
        DataBinding.DataSource = DSPadrao
        TabOrder = 12
        Visible = False
        Width = 378
      end
      object cxDBTextEdit11: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 285
        DataBinding.DataField = 'toleranciaf'
        DataBinding.DataSource = DSPadrao
        TabOrder = 11
        Width = 42
      end
      object cxDBTextEdit12: TcxDBTextEdit
        Tag = -1
        Left = 183
        Top = 353
        DataBinding.DataField = 'imagemcarros'
        DataBinding.DataSource = DSPadrao
        TabOrder = 13
        Width = 378
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 981
      ExplicitHeight = 521
      inherited cxGrid1: TcxGrid
        Width = 975
        Height = 515
        ExplicitWidth = 975
        ExplicitHeight = 515
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idempresa: TcxGridDBColumn
            Caption = 'Codigo'
            DataBinding.FieldName = 'idempresa'
          end
          object cxGrid1DBTableView1razaosocial: TcxGridDBColumn
            Caption = 'Razao Social'
            DataBinding.FieldName = 'razaosocial'
          end
          object cxGrid1DBTableView1endereco: TcxGridDBColumn
            Caption = 'Endere'#231'o'
            DataBinding.FieldName = 'endereco'
          end
          object cxGrid1DBTableView1fantasia: TcxGridDBColumn
            Caption = 'Fantasia'
            DataBinding.FieldName = 'fantasia'
          end
          object cxGrid1DBTableView1tolerancia: TcxGridDBColumn
            Caption = 'Tolerancia Min'
            DataBinding.FieldName = 'tolerancia'
            Width = 120
          end
          object cxGrid1DBTableView1cnpj: TcxGridDBColumn
            Caption = 'CNPJ'
            DataBinding.FieldName = 'cnpj'
            Width = 160
          end
          object cxGrid1DBTableView1mensagemreciboent: TcxGridDBColumn
            Caption = 'Mensagem Recibo'
            DataBinding.FieldName = 'mensagemreciboent'
          end
        end
      end
    end
  end
  inherited DSPadrao: TDataSource
    Left = 800
    Top = 152
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.AutoIncFields = 'idempresa'
    Left = 752
    Top = 144
    object TPadraoidempresa: TFDAutoIncField
      FieldName = 'idempresa'
      Origin = 'idempresa'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraorazaosocial: TStringField
      FieldName = 'razaosocial'
      Origin = 'razaosocial'
      Required = True
      Size = 45
    end
    object TPadraofantasia: TStringField
      FieldName = 'fantasia'
      Origin = 'fantasia'
      Required = True
      Size = 35
    end
    object TPadraotolerancia: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'tolerancia'
      Origin = 'tolerancia'
    end
    object TPadraocnpj: TStringField
      FieldName = 'cnpj'
      Origin = 'cnpj'
      Required = True
      Size = 18
    end
    object TPadraoendereco: TStringField
      FieldName = 'endereco'
      Origin = 'endereco'
      Required = True
      Size = 35
    end
    object TPadraomensagemreciboent: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'mensagemreciboent'
      Origin = 'mensagemreciboent'
      Size = 30
    end
    object TPadraotelefone: TStringField
      FieldName = 'telefone'
      Origin = 'telefone'
      Required = True
      Size = 25
    end
    object TPadraoemitenaimpressora: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'emitenaimpressora'
      Origin = 'emitenaimpressora'
      Size = 1
    end
    object TPadraotoleranciaf: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'toleranciaf'
      Origin = 'toleranciaf'
    end
    object TPadraoiniciorecibo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'iniciorecibo'
      Origin = 'iniciorecibo'
    end
    object TPadraoimagemcarros: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'imagemcarros'
      Origin = 'imagemcarros'
      Size = 120
    end
  end
  inherited DSRPadrao: TfrxDBDataset
    Left = 848
    Top = 3
  end
  inherited Relatorio: TfrxReport
    Left = 812
    Top = 87
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited MasterData1: TfrxMasterData
        object TPadraoidempresa: TfrxMemoView
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataField = 'idempresa'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idempresa"]')
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 75.590600000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          DataField = 'razaosocial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."razaosocial"]')
        end
        object TPadraofantasia: TfrxMemoView
          Left = 442.205010000000000000
          Width = 260.787570000000000000
          Height = 18.897650000000000000
          DataField = 'fantasia'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."fantasia"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 79.370130000000000000
          Width = 105.826840000000000000
          Memo.UTF8W = (
            'Raz'#227'o Social')
        end
        object Memo8: TfrxMemoView
          Left = 442.205010000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Fantasia')
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        inherited Memo6: TfrxMemoView
          Memo.UTF8W = (
            'Total de Registros:')
        end
        inherited Memo7: TfrxMemoView
          Memo.UTF8W = (
            '[Line#]')
        end
      end
      inherited PageHeader1: TfrxPageHeader
        inherited Date: TfrxMemoView
          Memo.UTF8W = (
            '[Date]')
        end
        inherited Time: TfrxMemoView
          Memo.UTF8W = (
            '[Time]')
        end
        inherited Page: TfrxMemoView
          Memo.UTF8W = (
            '[Page]')
        end
        inherited Memo1: TfrxMemoView
          Memo.UTF8W = (
            'CLICK ESTACIONAMENTO')
        end
        inherited Memo2: TfrxMemoView
          Memo.UTF8W = (
            'Titulo')
        end
        inherited Memo3: TfrxMemoView
          Memo.UTF8W = (
            'P'#225'gina:')
        end
      end
    end
  end
  inherited frxPDFExport1: TfrxPDFExport
    Left = 864
    Top = 15
  end
  inherited frxCSVExport1: TfrxCSVExport
    Left = 856
    Top = 7
  end
  inherited frxRTFExport1: TfrxRTFExport
    Left = 868
    Top = 15
  end
  inherited frxSimpleTextExport1: TfrxSimpleTextExport
    Left = 852
    Top = 15
  end
end
