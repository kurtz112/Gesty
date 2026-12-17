# Bloccare gli importi di un intervento

Quando un intervento è finito e fatturato, **Blocca Importi** congela i totali ai valori di quel momento: da allora una modifica a date o importi unitari non li cambia più. **Sblocca Importi** riporta il calcolo automatico. Vale per **Pronto Intervento** e per **Elenco Progetti** della schermata **Abitare Emergenza**.

## Prima di cominciare

Controllate che date e importi unitari siano giusti e che l'intervento non sia in modifica: il blocco congela quello che c'è salvato. Il riquadro con la previsione e il totale deve mostrare i valori che volete conservare.

## Bloccare

1. Evidenziate l'intervento nell'elenco.
2. Premete **Blocca Importi** (nella barra dell'elenco o in quella della scheda). Il programma chiede: "Gli importi di questo intervento verranno congelati ai valori attuali. Da quel momento non verranno più aggiornati, qualunque cosa cambi nelle date o negli importi unitari. Si desidera bloccare gli importi?"
3. Rispondete **Sì**. I totali diventano valori imposti (la **Previsione Di Spesa Forzata** prende il valore di oggi, per esempio 1.560,00) e compare **Importi Bloccati Il** (data e ora del blocco). Premete **Aggiorna** per vederli nell'elenco.

Da quel momento **Blocca Importi** è spento e **Sblocca Importi** è acceso. Il programma non fa più la domanda "L'importo era stato impostato a mano" al salvataggio: gli importi bloccati sono forzati di proposito.

## Sbloccare

1. Evidenziate l'intervento e premete **Sblocca Importi**.
2. Alla domanda "Gli importi torneranno a essere calcolati dai dati della scheda, e i valori congelati andranno persi. Si desidera sbloccare gli importi?" rispondete **Sì**.

![Gli importi di un intervento](../immagini/AbitareEmergenza/Bloccare-gli-importi-di-un-intervento-d1.png?larghezza=453)

⚠️ I valori congelati si perdono: se erano stati imposti a mano e diversi dal calcolo, non si recuperano. Annotateli prima.

## Casi particolari

- Su un intervento bloccato potete cambiare le date (per esempio portare la fine dal 09/04 al 30/04) e salvare: non compare nessuna domanda e la previsione resta a 1.560,00, mentre il calcolo sarebbe 2.610,00. Dopo **Sblocca Importi** la previsione torna a 2.610,00.
- Se invece l'importo è forzato a mano ma non bloccato, cambiando una data compare "La previsione di spesa era stato impostato a mano: 2.000,00 €. Con i dati appena modificati il calcolo da' 1.510,00 €. Si desidera aggiornare l'importo?": **No** lo conserva (la riga resta ambra, **Non Più Allineato** acceso), **Sì** toglie la forzatura.
- Un intervento duplicato con **Duplica Intervento** o **Duplica Progetto** non eredita né il blocco né gli importi forzati: parte con il calcolo automatico.
- Importi forzati a mano ma non bloccati compaiono con lo sfondo ambra e la casella **Non Più Allineato** quando non coincidono più con il calcolo; il blocco, invece, non segnala disallineamenti.
- Con la scheda in modifica o l'elenco vuoto i due pulsanti sono spenti.
- L'elenco **Coperture** e **Stato Copertura** usano gli importi bloccati: bloccare cambia quindi anche la quota coperta.
