inherited WizTirociniForm: TWizTirociniForm
  Caption = 'WizTirociniForm'
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 17
  inherited Wizard: TdxWizardControl
    ExplicitTop = 32
    ExplicitHeight = 447
    inherited pageWelcome: TdxWizardControlPage
      ExplicitLeft = 11
      ExplicitTop = 82
      ExplicitWidth = 723
      ExplicitHeight = 303
    end
    inherited pageFinish: TdxWizardControlPage
      Header.Description = ''
      ExplicitLeft = 11
      ExplicitTop = 82
      ExplicitWidth = 723
      ExplicitHeight = 303
    end
  end
  inherited dxBarManager: TdxBarManager
    PixelsPerInch = 96
  end
  inherited popActions: TdxBarPopupMenu
    PixelsPerInch = 96
  end
  inherited ActionList: TActionList
    Images = dx.Immagini
    Left = 216
  end
  inherited BasePopup: TdxBarPopupMenu
    PixelsPerInch = 96
  end
end
