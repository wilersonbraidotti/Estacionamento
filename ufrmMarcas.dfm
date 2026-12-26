inherited frmMarca: TfrmMarca
  Caption = 'Cadastro de Marcas'
  ExplicitWidth = 964
  ExplicitHeight = 494
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControl
    ActivePage = TabSheet1
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 940
      ExplicitHeight = 361
      object Label1: TLabel [0]
        Left = 43
        Top = 32
        Width = 48
        Height = 18
        Caption = 'C'#243'digo:'
      end
      object Label2: TLabel [1]
        Left = 24
        Top = 80
        Width = 67
        Height = 18
        Caption = 'Descri'#231#227'o:'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        ExplicitHeight = 26
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 103
        Top = 29
        DataBinding.DataField = 'idcameramarca'
        DataBinding.DataSource = DSPadrao
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 103
        Top = 77
        DataBinding.DataField = 'marca'
        DataBinding.DataSource = DSPadrao
        TabOrder = 3
        Width = 210
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 940
      ExplicitHeight = 361
      inherited cxGrid1: TcxGrid
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idcameramarca: TcxGridDBColumn
            Caption = 'Codigo'
            DataBinding.FieldName = 'idcameramarca'
          end
          object cxGrid1DBTableView1marca: TcxGridDBColumn
            Caption = 'Marca'
            DataBinding.FieldName = 'marca'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      'select * from cameramarca'
      '')
    object TPadraoidcameramarca: TIntegerField
      FieldName = 'idcameramarca'
      Origin = 'idcameramarca'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object TPadraomarca: TStringField
      FieldName = 'marca'
      Origin = 'marca'
      Required = True
      Size = 30
    end
  end
  inherited Relatorio: TfrxReport
    Left = 396
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited MasterData1: TfrxMasterData
        object TPadraoidcameramarca: TfrxMemoView
          Left = 5.000000000000000000
          Top = 0.684910000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idcameramarca'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idcameramarca"]')
        end
        object TPadraomarca: TfrxMemoView
          Left = 232.000000000000000000
          Top = 0.684910000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DataField = 'marca'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."marca"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Memo.UTF8W = (
            'Marca')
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
        inherited Line3: TfrxLineView
          Top = 0.236240000000009300
        end
        inherited Line4: TfrxLineView
          Top = 26.015769999999970000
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
          Top = 5.779530000000000000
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
        inherited Picture1: TfrxPictureView
          Top = 3.779530000000000000
        end
      end
    end
  end
end
