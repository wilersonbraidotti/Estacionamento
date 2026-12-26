inherited frmCor: TfrmCor
  Caption = 'Convers'#227'o de Cor'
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
      object Label2: TLabel [0]
        Left = 32
        Top = 80
        Width = 74
        Height = 18
        Caption = 'Convers'#227'o:'
      end
      object Label1: TLabel [1]
        Left = 24
        Top = 32
        Width = 83
        Height = 18
        Caption = 'Cor Camera:'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        ExplicitHeight = 26
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 119
        Top = 77
        DataBinding.DataField = 'novacor'
        DataBinding.DataSource = DSPadrao
        TabOrder = 3
        Width = 210
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 119
        Top = 29
        DataBinding.DataField = 'corcamera'
        DataBinding.DataSource = DSPadrao
        TabOrder = 2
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
          object cxGrid1DBTableView1corcamera: TcxGridDBColumn
            Caption = 'Cor Camera'
            DataBinding.FieldName = 'corcamera'
          end
          object cxGrid1DBTableView1novacor: TcxGridDBColumn
            Caption = 'Conversao'
            DataBinding.FieldName = 'novacor'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      'select * from convertecor'
      '')
    object TPadraocorcamera: TStringField
      FieldName = 'corcamera'
      Origin = 'corcamera'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 25
    end
    object TPadraonovacor: TStringField
      FieldName = 'novacor'
      Origin = 'novacor'
      Required = True
      Size = 25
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
        object TPadraocorcamera: TfrxMemoView
          Left = 3.000000000000000000
          Top = 0.684910000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataField = 'corcamera'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."corcamera"]')
        end
        object TPadraonovacor: TfrxMemoView
          Left = 228.000000000000000000
          Top = 0.684910000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataField = 'novacor'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."novacor"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Width = 96.133890000000000000
          Memo.UTF8W = (
            'Cor Camera')
        end
        inherited Memo5: TfrxMemoView
          Width = 94.133890000000000000
          Memo.UTF8W = (
            'Convers'#227'o')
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
