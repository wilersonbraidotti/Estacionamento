object DM: TDM
  OldCreateOrder = False
  Height = 534
  Width = 962
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 192
    Top = 24
  end
  object FDTransaction1: TFDTransaction
    Connection = FDCon
    Left = 292
    Top = 28
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    Left = 396
    Top = 24
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    Left = 528
    Top = 24
  end
  object FDCon: TFDConnection
    Params.Strings = (
      'ConnectionDef=ESTACIONAMENTO')
    FormatOptions.AssignedValues = [fvFmtDisplayNumeric]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert]
    Connected = True
    LoginPrompt = False
    Transaction = FDTransaction1
    Left = 32
    Top = 24
  end
end
