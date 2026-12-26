inherited frmTabelaPreco: TfrmTabelaPreco
  Caption = 'Cadastro das Tabelas de Pre'#231'o'
  ClientHeight = 585
  ClientWidth = 1058
  ExplicitWidth = 1074
  ExplicitHeight = 624
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 1058
    ExplicitWidth = 1058
  end
  inherited PageControl1: TPageControl
    Width = 1058
    Height = 522
    ActivePage = TabSheet1
    ExplicitWidth = 1058
    ExplicitHeight = 522
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 1050
      ExplicitHeight = 491
      object Label1: TLabel [0]
        Left = 112
        Top = 32
        Width = 48
        Height = 18
        Caption = 'C'#243'digo:'
      end
      object Label2: TLabel [1]
        Left = 85
        Top = 120
        Width = 76
        Height = 18
        Caption = 'Hora Inicial:'
      end
      object Label5: TLabel [2]
        Left = 64
        Top = 77
        Width = 99
        Height = 18
        Caption = 'Tipo Cobran'#231'a:'
      end
      object Label3: TLabel [3]
        Left = 247
        Top = 120
        Width = 69
        Height = 18
        Caption = 'Hora Final:'
      end
      object Label4: TLabel [4]
        Left = 121
        Top = 168
        Width = 37
        Height = 18
        Caption = 'Valor:'
      end
      object Label6: TLabel [5]
        Left = 98
        Top = 216
        Width = 59
        Height = 18
        Caption = 'Adicional:'
      end
      object Label7: TLabel [6]
        Left = 85
        Top = 264
        Width = 71
        Height = 18
        Caption = 'Toler'#226'ncia:'
        Visible = False
      end
      object Label8: TLabel [7]
        Left = 392
        Top = 50
        Width = 105
        Height = 18
        Caption = 'Tipo Mensalista:'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        TabOrder = 8
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        TabOrder = 9
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 167
        Top = 29
        DataBinding.DataField = 'idtabelapreco'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 0
        Width = 121
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 167
        Top = 117
        DataBinding.DataField = 'horai'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 42
      end
      object cxDBLookupComboBox3: TcxDBLookupComboBox
        Tag = -1
        Left = 167
        Top = 73
        DataBinding.DataField = 'tipocobranca'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.DropDownListStyle = lsFixedList
        Properties.ImmediatePost = True
        Properties.KeyFieldNames = 'tipocobranca'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = DSTipoCob
        TabOrder = 1
        Width = 209
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Tag = -1
        Left = 334
        Top = 117
        DataBinding.DataField = 'horaf'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 4
        Width = 42
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 167
        Top = 165
        DataBinding.DataField = 'valor'
        DataBinding.DataSource = DSPadrao
        Properties.DisplayFormat = ',0.00;-,0.00'
        TabOrder = 5
        Width = 121
      end
      object cxDBCurrencyEdit2: TcxDBCurrencyEdit
        Left = 167
        Top = 213
        DataBinding.DataField = 'adicional'
        DataBinding.DataSource = DSPadrao
        Properties.DisplayFormat = ',0.00;-,0.00'
        TabOrder = 6
        Width = 121
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Tag = -1
        Left = 167
        Top = 261
        DataBinding.DataField = 'tolerancia'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 7
        Visible = False
        Width = 42
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 390
        Top = 73
        DataBinding.DataField = 'tipomensalista'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.DropDownListStyle = lsFixedList
        Properties.ImmediatePost = True
        Properties.KeyFieldNames = 'tipomensalista'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = DSTipoVeiculo
        TabOrder = 2
        Width = 209
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitWidth = 1050
      ExplicitHeight = 491
      inherited cxGrid1: TcxGrid
        Width = 1044
        Height = 485
        ExplicitWidth = 1044
        ExplicitHeight = 485
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idtabelapreco: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idtabelapreco'
          end
          object cxGrid1DBTableView1descrcobranca: TcxGridDBColumn
            Caption = 'Tipo Cobranca'
            DataBinding.FieldName = 'descrcobranca'
          end
          object cxGrid1DBTableView1desctipoveiculo: TcxGridDBColumn
            Caption = 'Tipo Mensalista'
            DataBinding.FieldName = 'desctipoveiculo'
          end
          object cxGrid1DBTableView1horai: TcxGridDBColumn
            Caption = 'Hora Inicial'
            DataBinding.FieldName = 'horai'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Width = 94
          end
          object cxGrid1DBTableView1horaf: TcxGridDBColumn
            Caption = 'Hora Final'
            DataBinding.FieldName = 'horaf'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
          end
          object cxGrid1DBTableView1valor: TcxGridDBColumn
            Caption = 'Valor'
            DataBinding.FieldName = 'valor'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taRightJustify
            Width = 96
          end
          object cxGrid1DBTableView1adicional: TcxGridDBColumn
            Caption = 'Adicional'
            DataBinding.FieldName = 'adicional'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taRightJustify
            Width = 102
          end
        end
      end
    end
  end
  inherited DSPadrao: TDataSource
    Left = 704
    Top = 152
  end
  inherited TPadrao: TFDQuery
    OnNewRecord = TPadraoNewRecord
    UpdateOptions.AutoIncFields = 'idtabelapreco'
    SQL.Strings = (
      'select * from tabelapreco'
      'order by tipocobranca, horai')
    Left = 664
    Top = 88
    object TPadraoidtabelapreco: TFDAutoIncField
      FieldName = 'idtabelapreco'
      Origin = 'idtabelapreco'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraotipocobranca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipocobranca'
      Origin = 'tipocobranca'
      Size = 1
    end
    object TPadraohorai: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'horai'
      Origin = 'horai'
    end
    object TPadraohoraf: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'horaf'
      Origin = 'horaf'
    end
    object TPadraovalor: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor'
      Origin = 'valor'
      Precision = 18
      Size = 2
    end
    object TPadraoadicional: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'adicional'
      Origin = 'adicional'
      Precision = 18
      Size = 2
    end
    object TPadraotolerancia: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'tolerancia'
      Origin = 'tolerancia'
    end
    object TPadraodescrcobranca: TStringField
      FieldKind = fkLookup
      FieldName = 'descrcobranca'
      LookupDataSet = TipoCob
      LookupKeyFields = 'tipocobranca'
      LookupResultField = 'descricao'
      KeyFields = 'tipocobranca'
      Size = 15
      Lookup = True
    end
    object TPadraotipomensalista: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipomensalista'
      Origin = 'tipomensalista'
      Size = 1
    end
    object TPadraodesctipoveiculo: TStringField
      FieldKind = fkLookup
      FieldName = 'desctipoveiculo'
      LookupDataSet = TipoVeiculo
      LookupKeyFields = 'tipomensalista'
      LookupResultField = 'descricao'
      KeyFields = 'tipomensalista'
      Lookup = True
    end
  end
  inherited AList: TActionList
    Left = 852
    Top = 11
  end
  inherited DSRPadrao: TfrxDBDataset
    Left = 952
    Top = 19
  end
  inherited Relatorio: TfrxReport
    Left = 732
    Top = 79
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited MasterData1: TfrxMasterData
        Top = 207.874150000000000000
        object TPadraoidtabelapreco: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idtabelapreco'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idtabelapreco"]')
        end
        object TPadraodescrcobranca: TfrxMemoView
          Left = 90.708720000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'descrcobranca'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descrcobranca"]')
        end
        object TPadraohorai: TfrxMemoView
          Left = 207.874150000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'horai'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."horai"]')
          ParentFont = False
        end
        object TPadraohoraf: TfrxMemoView
          Left = 266.685220000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'horaf'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."horaf"]')
          ParentFont = False
        end
        object TPadraovalor: TfrxMemoView
          Left = 325.039580000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'valor'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valor"]')
          ParentFont = False
        end
        object TPadraoadicional: TfrxMemoView
          Left = 431.866420000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'adicional'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."adicional"]')
          ParentFont = False
        end
        object TPadraodesctipoveiculo: TfrxMemoView
          Left = 540.472790000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'desctipoveiculo'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."desctipoveiculo"]')
          ParentFont = False
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Height = 30.236240000000000000
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 86.929190000000000000
          Top = 1.000000000000000000
          Width = 113.385900000000000000
          Memo.UTF8W = (
            'Tipo Cobran'#231'a')
        end
        inherited Line1: TfrxLineView
          Align = baNone
          Left = 0.000000000000000000
          Top = 23.913420000000000000
        end
        object Memo8: TfrxMemoView
          Left = 207.874150000000000000
          Top = 1.000000000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Hora I')
        end
        object Memo9: TfrxMemoView
          Left = 265.567100000000000000
          Top = 1.000000000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Hora F')
        end
        object Memo10: TfrxMemoView
          Left = 325.039580000000000000
          Top = 1.000000000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 431.866420000000000000
          Top = 1.000000000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Adicional')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 543.472790000000000000
          Top = 1.000000000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo Veiculo')
          ParentFont = False
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Top = 291.023810000000000000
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
    Left = 848
    Top = 7
  end
  inherited frxCSVExport1: TfrxCSVExport
    Left = 848
    Top = 15
  end
  inherited frxRTFExport1: TfrxRTFExport
    Left = 852
    Top = 7
  end
  inherited frxSimpleTextExport1: TfrxSimpleTextExport
    Left = 852
    Top = 15
  end
  object DSTipoCob: TDataSource
    AutoEdit = False
    DataSet = TipoCob
    Left = 832
    Top = 144
  end
  object TipoCob: TFDQuery
    Active = True
    Connection = DM.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from tipocobranca'
      'order by descricao')
    Left = 928
    Top = 144
    object TipoCobtipocobranca: TStringField
      FieldName = 'tipocobranca'
      Origin = 'tipocobranca'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object TipoCobdescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 15
    end
  end
  object DSTipoVeiculo: TDataSource
    AutoEdit = False
    DataSet = TipoVeiculo
    Left = 624
    Top = 280
  end
  object TipoVeiculo: TFDQuery
    Active = True
    Connection = DM.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from tipomensalista'
      'order by descricao')
    Left = 720
    Top = 280
    object TipoVeiculotipomensalista: TStringField
      FieldName = 'tipomensalista'
      Origin = 'tipomensalista'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object TipoVeiculodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
    end
  end
end
