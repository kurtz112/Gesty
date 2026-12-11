inherited FormOrientamento: TFormOrientamento
  Caption = 'Orientamento'
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited dxBarManager: TdxBarManager
    PixelsPerInch = 96
  end
  inherited popActions: TdxBarPopupMenu
    PixelsPerInch = 96
  end
  object ActionList: TActionList
    Images = dx.Immagini
    Left = 216
    Top = 88
    object RegistraInterazione: TAction
      Caption = 'Registra Interazione'
      Hint = 'Annota una telefonata, una mail ricevuta o un incontro sulla scheda del contatto'
      ImageIndex = 462
      OnExecute = RegistraInterazioneExecute
    end
    object CreaSchedaStudente: TAction
      Caption = 'Crea Scheda Studente'
      Hint = 'Crea la scheda dello studente (anche senza progetto), travasa le segnalazioni BES e porta il contatto a Immatricolato'
      ImageIndex = 1797
      OnExecute = CreaSchedaStudenteExecute
    end
    object IscriviAlProgetto: TAction
      Caption = 'Iscrivi Al Progetto'
      Hint = 'Iscrive il contatto, che ha gia'#39' la scheda studente, a uno dei progetti del suo percorso di interesse'
      ImageIndex = 1796
      OnExecute = IscriviAlProgettoExecute
    end
    object DestinatariAttivita: TAction
      Caption = 'Destinatari: Attivit'#224' Selezionata'
      Hint = 'Elenco dei partecipanti da convocare all'#39'attivit'#224' selezionata nel calendario'
      ImageIndex = 1005
      OnExecute = DestinatariAttivitaExecute
    end
    object DestinatariScadenze: TAction
      Caption = 'Destinatari: Scadenze Non Rispettate'
      Hint = 'Elenco dei contatti con almeno una scadenza superata'
      ImageIndex = 1005
      OnExecute = DestinatariScadenzeExecute
    end
    object DestinatariStato: TAction
      Caption = 'Destinatari: Stessa Fase'
      Hint = 'Elenco dei contatti nella stessa fase del percorso del contatto selezionato'
      ImageIndex = 1005
      OnExecute = DestinatariStatoExecute
    end
    object InviaComunicazioni: TAction
      Caption = 'Invia Comunicazioni'
      Hint = 'Spedisce il modello selezionato a tutti i destinatari spedibili dell'#39'elenco'
      ImageIndex = 1801
      OnExecute = InviaComunicazioniExecute
    end
    object AttivaPlacement: TAction
      Caption = 'Attiva Placement'
      Hint = 'Iscrive il diplomato selezionato allo sportello Placement ITS di Servizi al Lavoro'
      ImageIndex = 1490
      OnExecute = AttivaPlacementExecute
    end
    object AggiungiPartecipanti: TAction
      Caption = 'Aggiungi Partecipanti'
      Hint = 'Sceglie fra i contatti dell'#39'ente quelli da aggiungere all'#39'attivit'#224' selezionata nel calendario'
      ImageIndex = 1796
      OnExecute = AggiungiPartecipantiExecute
    end
    object SegnaPresenti: TAction
      Caption = 'Presenti'
      Hint = 'Segna presenti i partecipanti selezionati'
      ImageIndex = 546
      OnExecute = SegnaPresentiExecute
    end
    object SegnaAssenti: TAction
      Caption = 'Assenti'
      Hint = 'Segna assenti i partecipanti selezionati'
      ImageIndex = 549
      OnExecute = SegnaAssentiExecute
    end
    object TuttiPresenti: TAction
      Caption = 'Tutti Presenti'
      Hint = 'Segna presenti tutti i partecipanti invitati o confermati'
      ImageIndex = 546
      OnExecute = TuttiPresentiExecute
    end
    object ImportaPlacement: TAction
      Caption = 'Importa Placement'
      Hint = 'Importa nella classe del diplomato selezionato il foglio di placement del cliente: una rilevazione per riga, con riepilogo e conferma prima di scrivere'
      ImageIndex = 1346
      OnExecute = ImportaPlacementExecute
    end
  end
end
