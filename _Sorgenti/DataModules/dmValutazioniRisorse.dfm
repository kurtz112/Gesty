inherited ValutazioniRisorse: TValutazioniRisorse
  Height = 176
  Width = 87
  PixelsPerInch = 96
  inherited dbMaster: TdbMaster
    DataSets = <
      item
        DisplayName = 'Valutazioni'
        DataSet = Valutazioni
        IncludeInOpen = False
        OnClose = ocPost
      end
      item
        DisplayName = 'DaValutare'
        DataSet = DaValutare
        IncludeInOpen = False
        OnClose = ocPost
      end>
  end
  object Valutazioni: TzFbDataSet
    ActivationMode = amManual
    AutoCommit = False
    TableName = 'RISORSE_VALUTAZIONI_ELENCO'
    Left = 24
    Top = 64
  end
  object DaValutare: TzFbDataSet
    ActivationMode = amManual
    AutoCommit = False
    TableName = 'RISORSE_VALUTAZIONI_DA_VALUTARE'
    Left = 24
    Top = 112
  end
end
