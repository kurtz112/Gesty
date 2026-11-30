inherited Orientamento: TOrientamento
  Width = 209
  object dlgInterazione: TzDbCardDlg
    Caption = 'Interazione'
    CardID = 'Interazione'
    Left = 128
    Top = 8
  end
  object dlgPartecipanti: TzDbViewDlg
    Caption = 'Aggiungi Partecipanti'
    ToolActions = <>
    Options = [ddAutoAppend, ddAutoPost, ddShowSelectBtns, ddRaiseOnError]
    Left = 128
    Top = 64
  end
  object dlgProgetto: TzDbViewDlg
    Caption = 'Iscrivi Al Progetto'
    ToolActions = <>
    Options = []
    Left = 128
    Top = 120
  end
  object dlgAttivita: TzDbCardDlg
    Caption = 'Attivit'#224
    CardID = 'Orientamento.Orientamento_Attivita'
    Left = 128
    Top = 176
  end
end
