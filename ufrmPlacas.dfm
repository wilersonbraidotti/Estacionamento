inherited frmPlacas: TfrmPlacas
  Caption = 'Cadastro de Placas'
  ClientHeight = 571
  ClientWidth = 1042
  ExplicitWidth = 1058
  ExplicitHeight = 610
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 1042
    ExplicitWidth = 1042
  end
  inherited PageControl1: TPageControl
    Width = 1042
    Height = 508
    ActivePage = TabSheet1
    ExplicitTop = 67
    ExplicitWidth = 1042
    ExplicitHeight = 508
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1034
      ExplicitHeight = 477
      object Label1: TLabel [0]
        Left = 24
        Top = 32
        Width = 48
        Height = 18
        Caption = 'C'#243'digo:'
      end
      object Label2: TLabel [1]
        Left = 24
        Top = 72
        Width = 38
        Height = 18
        Caption = 'Placa:'
      end
      object Label3: TLabel [2]
        Left = 24
        Top = 112
        Width = 107
        Height = 18
        Caption = 'Marca / Modelo:'
      end
      object Label4: TLabel [3]
        Left = 24
        Top = 152
        Width = 27
        Height = 18
        Caption = 'Cor:'
      end
      object Label5: TLabel [4]
        Left = 24
        Top = 196
        Width = 99
        Height = 18
        Caption = 'Tipo Cobran'#231'a:'
      end
      object Label6: TLabel [5]
        Left = 24
        Top = 236
        Width = 82
        Height = 18
        Caption = 'Tipo Ve'#237'culo:'
      end
      object Label7: TLabel [6]
        Left = 24
        Top = 276
        Width = 72
        Height = 18
        Caption = 'Mensalista:'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 841
        Top = 109
        ExplicitLeft = 841
        ExplicitTop = 109
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 690
        Top = 109
        ExplicitLeft = 690
        ExplicitTop = 109
        ExplicitHeight = 26
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 159
        Top = 29
        DataBinding.DataField = 'idplaca'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 159
        Top = 109
        DataBinding.DataField = 'marcamodelo'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 4
        Width = 378
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 159
        Top = 149
        DataBinding.DataField = 'cor'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 5
        Width = 378
      end
      object cxDBLookupComboBox3: TcxDBLookupComboBox
        Left = 159
        Top = 193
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
        TabOrder = 6
        OnExit = cxDBLookupComboBox3Exit
        Width = 209
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 159
        Top = 233
        DataBinding.DataField = 'idtipoveiculo'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.DropDownListStyle = lsFixedList
        Properties.ImmediatePost = True
        Properties.KeyFieldNames = 'idtipoveiculo'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = DSTipoVeiculo
        TabOrder = 7
        Width = 209
      end
      object cxDBLookupComboBox4: TcxDBLookupComboBox
        Left = 159
        Top = 273
        DataBinding.DataField = 'idmensalistas'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.DropDownListStyle = lsFixedList
        Properties.ImmediatePost = True
        Properties.KeyFieldNames = 'idmensalistas'
        Properties.ListColumns = <
          item
            FieldName = 'nome'
          end>
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = DSMensalista
        TabOrder = 8
        Width = 378
      end
      object Button1: TButton
        Left = 552
        Top = 272
        Width = 145
        Height = 27
        Caption = 'N'#227'o '#233' Mensalista'
        TabOrder = 9
        OnClick = Button1Click
      end
      object cxDBMaskEdit1: TcxDBMaskEdit
        Tag = -1
        Left = 159
        Top = 69
        DataBinding.DataField = 'placa'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = 'AAA-AAAA'
        TabOrder = 3
        Width = 137
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 159
        Top = 320
        Caption = 'N'#227'o Cobrar e n'#227'o emitir a entrada'
        DataBinding.DataField = 'naocobra'
        DataBinding.DataSource = DSPadrao
        Properties.ValueChecked = 'S'
        Properties.ValueUnchecked = 'N'
        TabOrder = 10
        Width = 289
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1034
      ExplicitHeight = 477
      inherited cxGrid1: TcxGrid
        Width = 1028
        Height = 471
        ExplicitWidth = 1028
        ExplicitHeight = 471
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idplaca: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idplaca'
          end
          object cxGrid1DBTableView1placa: TcxGridDBColumn
            Caption = 'Placa'
            DataBinding.FieldName = 'placa'
            Width = 80
          end
          object cxGrid1DBTableView1marcamodelo: TcxGridDBColumn
            Caption = 'Marca / Modelo'
            DataBinding.FieldName = 'marcamodelo'
          end
          object cxGrid1DBTableView1cor: TcxGridDBColumn
            Caption = 'Cor'
            DataBinding.FieldName = 'cor'
          end
          object cxGrid1DBTableView1cobranca: TcxGridDBColumn
            Caption = 'Tipo Cob.'
            DataBinding.FieldName = 'cobranca'
          end
          object cxGrid1DBTableView1tipoveiculo: TcxGridDBColumn
            Caption = 'Tipo Veiculo'
            DataBinding.FieldName = 'tipoveiculo'
          end
          object cxGrid1DBTableView1nomemensalista: TcxGridDBColumn
            Caption = 'Mensalista'
            DataBinding.FieldName = 'nomemensalista'
          end
          object cxGrid1DBTableView1naocobra: TcxGridDBColumn
            Caption = 'N'#227'o Cobrar'
            DataBinding.FieldName = 'naocobra'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Width = 90
          end
        end
      end
    end
  end
  inherited DSPadrao: TDataSource
    OnDataChange = DSPadraoDataChange
    Left = 736
    Top = 408
  end
  inherited TPadrao: TFDQuery
    BeforePost = TPadraoBeforePost
    OnNewRecord = TPadraoNewRecord
    UpdateOptions.AutoIncFields = 'idplaca'
    SQL.Strings = (
      'select * from placas'
      'order by placa')
    Left = 832
    Top = 408
    object TPadraoidplaca: TFDAutoIncField
      FieldName = 'idplaca'
      Origin = 'idplaca'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraoplaca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'placa'
      Required = True
      Size = 8
    end
    object TPadraotipocobranca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipocobranca'
      Origin = 'tipocobranca'
      Size = 1
    end
    object TPadraomarcamodelo: TStringField
      FieldName = 'marcamodelo'
      Origin = 'marcamodelo'
      Required = True
      Size = 40
    end
    object TPadraocor: TStringField
      FieldName = 'cor'
      Origin = 'cor'
      Required = True
      Size = 25
    end
    object TPadraoidmensalistas: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idmensalistas'
      Origin = 'idmensalistas'
    end
    object TPadraoidtipoveiculo: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idtipoveiculo'
      Origin = 'idtipoveiculo'
    end
    object TPadraocobranca: TStringField
      FieldKind = fkLookup
      FieldName = 'cobranca'
      LookupDataSet = TipoCob
      LookupKeyFields = 'tipocobranca'
      LookupResultField = 'descricao'
      KeyFields = 'tipocobranca'
      Size = 15
      Lookup = True
    end
    object TPadraotipoveiculo: TStringField
      FieldKind = fkLookup
      FieldName = 'tipoveiculo'
      LookupDataSet = TipoVeiculo
      LookupKeyFields = 'idtipoveiculo'
      LookupResultField = 'descricao'
      KeyFields = 'idtipoveiculo'
      Size = 15
      Lookup = True
    end
    object TPadraonomemensalista: TStringField
      FieldKind = fkLookup
      FieldName = 'nomemensalista'
      LookupDataSet = Mensalista
      LookupKeyFields = 'idmensalistas'
      LookupResultField = 'nome'
      KeyFields = 'idmensalistas'
      Size = 45
      Lookup = True
    end
    object TPadraonaocobra: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'naocobra'
      Origin = 'naocobra'
      Size = 1
    end
  end
  inherited AList: TActionList
    Left = 852
    Top = 3
  end
  inherited DSRPadrao: TfrxDBDataset
    Left = 968
    Top = 19
  end
  inherited Relatorio: TfrxReport
    Left = 892
    Top = 95
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited MasterData1: TfrxMasterData
        Height = 45.354360000000000000
        Top = 230.551330000000000000
        object TPadraoidplaca: TfrxMemoView
          Left = 3.779530000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'idplaca'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idplaca"]')
        end
        object TPadraoplaca: TfrxMemoView
          Left = 64.252010000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'placa'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."placa"]')
        end
        object TPadraomarcamodelo: TfrxMemoView
          Left = 151.181200000000000000
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          DataField = 'marcamodelo'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."marcamodelo"]')
        end
        object TPadraocor: TfrxMemoView
          Left = 480.000310000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataField = 'cor'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."cor"]')
        end
        object TPadraocobranca: TfrxMemoView
          Left = 3.779530000000000000
          Top = 22.677180000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          DataField = 'cobranca'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."cobranca"]')
        end
        object TPadraotipoveiculo: TfrxMemoView
          Left = 151.181200000000000000
          Top = 22.677180000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataField = 'tipoveiculo'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."tipoveiculo"]')
        end
        object TPadraonomemensalista: TfrxMemoView
          Left = 279.685220000000000000
          Top = 22.677180000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          DataField = 'nomemensalista'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."nomemensalista"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Height = 52.913420000000000000
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 64.252010000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Memo.UTF8W = (
            'Placa')
        end
        inherited Line1: TfrxLineView
          Align = baNone
          Left = 2.779530000000000000
          Top = 47.913420000000000000
        end
        object Memo8: TfrxMemoView
          Left = 151.181200000000000000
          Top = 1.000000000000000000
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Marca / Modelo')
        end
        object Memo9: TfrxMemoView
          Left = 483.779840000000000000
          Top = 0.779530000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Cor')
        end
        object Memo10: TfrxMemoView
          Left = 3.779530000000000000
          Top = 22.677180000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Tipo Cobran'#231'a')
        end
        object Memo11: TfrxMemoView
          Left = 151.181200000000000000
          Top = 22.677180000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Tipo Ve'#237'culo')
        end
        object Memo12: TfrxMemoView
          Left = 279.685220000000000000
          Top = 22.677180000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Nome Mensalista')
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Top = 336.378170000000000000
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
            'TUBAR'#195'O AUTO CENTER')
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
    Top = 7
  end
  inherited frxCSVExport1: TfrxCSVExport
    Left = 864
    Top = 7
  end
  inherited frxRTFExport1: TfrxRTFExport
    Left = 860
    Top = 15
  end
  inherited frxSimpleTextExport1: TfrxSimpleTextExport
    Left = 860
    Top = 15
  end
  object DSTipoCob: TDataSource
    AutoEdit = False
    DataSet = TipoCob
    Left = 624
    Top = 224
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
    Left = 720
    Top = 224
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
      'select * from tipoveiculo'
      'order by descricao')
    Left = 720
    Top = 280
    object TipoVeiculoidtipoveiculo: TFDAutoIncField
      FieldName = 'idtipoveiculo'
      Origin = 'idtipoveiculo'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TipoVeiculotipoveiculo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipoveiculo'
      Origin = 'tipoveiculo'
      Size = 1
    end
    object TipoVeiculodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 15
    end
  end
  object DSMensalista: TDataSource
    AutoEdit = False
    DataSet = Mensalista
    Left = 808
    Top = 280
  end
  object Mensalista: TFDQuery
    Active = True
    Connection = DM.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from mensalistas')
    Left = 904
    Top = 280
    object Mensalistaidmensalistas: TFDAutoIncField
      FieldName = 'idmensalistas'
      Origin = 'idmensalistas'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Mensalistanome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 45
    end
    object Mensalistatelefone: TStringField
      FieldName = 'telefone'
      Origin = 'telefone'
      Required = True
    end
    object Mensalistatag: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tag'
      Origin = 'tag'
      Size = 15
    end
    object Mensalistatipomensalista: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipomensalista'
      Origin = 'tipomensalista'
      Size = 1
    end
    object Mensalistadatacadastro: TDateField
      FieldName = 'datacadastro'
      Origin = 'datacadastro'
      Required = True
    end
    object Mensalistadiacobranca: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'diacobranca'
      Origin = 'diacobranca'
    end
    object Mensalistadatadesistencia: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'datadesistencia'
      Origin = 'datadesistencia'
    end
  end
end
