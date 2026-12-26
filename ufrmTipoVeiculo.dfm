inherited frmTipoVeiculo: TfrmTipoVeiculo
  Caption = 'Cadastro de Tipos de Ve'#237'culo'
  ClientHeight = 605
  ClientWidth = 1060
  ExplicitWidth = 1076
  ExplicitHeight = 644
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 1060
    ExplicitWidth = 120
  end
  inherited PageControl1: TPageControl
    Width = 1060
    Height = 542
    ActivePage = TabSheet1
    ExplicitWidth = 120
    ExplicitHeight = 542
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 112
      ExplicitHeight = 511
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
        Width = 67
        Height = 18
        Caption = 'Descri'#231#227'o:'
      end
      object Label3: TLabel [2]
        Left = 24
        Top = 112
        Width = 33
        Height = 18
        Caption = 'Tipo:'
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
        DataBinding.DataField = 'idtipoveiculo'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Tag = -1
        Left = 159
        Top = 69
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        TabOrder = 3
        Width = 378
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Tag = -1
        Left = 159
        Top = 109
        DataBinding.DataField = 'tipoveiculo'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 66
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1052
      ExplicitHeight = 511
      inherited cxGrid1: TcxGrid
        Width = 1046
        Height = 505
        ExplicitWidth = 1046
        ExplicitHeight = 505
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idtipoveiculo: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idtipoveiculo'
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
          end
          object cxGrid1DBTableView1tipoveiculo: TcxGridDBColumn
            Caption = 'Tipo'
            DataBinding.FieldName = 'tipoveiculo'
            Width = 64
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idtipoveiculo'
    SQL.Strings = (
      'select * from tipoveiculo'
      'order by idtipoveiculo')
    object TPadraoidtipoveiculo: TFDAutoIncField
      FieldName = 'idtipoveiculo'
      Origin = 'idtipoveiculo'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraotipoveiculo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipoveiculo'
      Origin = 'tipoveiculo'
      Size = 1
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 15
    end
  end
  inherited Relatorio: TfrxReport
    Left = 388
    Top = 271
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited MasterData1: TfrxMasterData
        object TPadraoidtipoveiculo: TfrxMemoView
          Left = 3.779530000000000000
          Top = 0.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idtipoveiculo'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idtipoveiculo"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 98.267780000000000000
          Top = 1.000000000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
        end
        object TPadraotipoveiculo: TfrxMemoView
          Left = 570.709030000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          DataField = 'tipoveiculo'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."tipoveiculo"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 98.267780000000000000
          Top = 1.000000000000000000
          Width = 86.929190000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o')
        end
        object Memo8: TfrxMemoView
          Left = 570.709030000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Tipo')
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
