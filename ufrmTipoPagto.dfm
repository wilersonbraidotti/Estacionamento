inherited frmTipoPagto: TfrmTipoPagto
  Caption = 'Cadastro de Tipos de Pagamento'
  ClientHeight = 613
  ClientWidth = 943
  ExplicitWidth = 959
  ExplicitHeight = 652
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 943
    ExplicitWidth = 943
  end
  inherited PageControl1: TPageControl
    Width = 943
    Height = 550
    ActivePage = TabSheet1
    ExplicitWidth = 943
    ExplicitHeight = 550
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 935
      ExplicitHeight = 519
      object Label1: TLabel [0]
        Left = 24
        Top = 32
        Width = 48
        Height = 18
        Caption = 'C'#243'digo:'
      end
      object Label2: TLabel [1]
        Left = 24
        Top = 64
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
        Left = 159
        Top = 29
        DataBinding.DataField = 'idtipopagto'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Tag = -1
        Left = 159
        Top = 61
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        TabOrder = 3
        Width = 378
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 935
      ExplicitHeight = 519
      inherited cxGrid1: TcxGrid
        Width = 929
        Height = 513
        ExplicitWidth = 929
        ExplicitHeight = 513
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idtipopagto: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idtipopagto'
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            Width = 335
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idtipopagto'
    SQL.Strings = (
      'select * from tipopagto'
      'order by idtipopagto')
    object TPadraoidtipopagto: TFDAutoIncField
      FieldName = 'idtipopagto'
      Origin = 'idtipopagto'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
    end
  end
  inherited Relatorio: TfrxReport
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited MasterData1: TfrxMasterData
        object TPadraoidtipopagto: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idtipopagto'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idtipopagto"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 230.551330000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Width = 109.606370000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o')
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
