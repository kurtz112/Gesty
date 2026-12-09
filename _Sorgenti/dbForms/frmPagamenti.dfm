inherited FormPagamenti: TFormPagamenti
  Caption = 'Tabelle'
  ClientHeight = 465
  OnCreate = FormCreate
  TextHeight = 15
  inherited dxBarManager: TdxBarManager
    PixelsPerInch = 96
  end
  inherited popActions: TdxBarPopupMenu
    PixelsPerInch = 96
  end
  object ActionList: TActionList
    Images = dx.Immagini
    Left = 240
    Top = 72
    object Rettifica: TAction
      Caption = 'Rettifica'
      ImageIndex = 1722
      OnExecute = RettificaExecute
    end
  end
end
