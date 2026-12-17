# Incassi

La schermata **Incassi** mostra le scadenze dei documenti contabili emessi o ricevuti dall'ente, cioè le rate da incassare o da pagare, con quanto è già stato incassato e quanto resta. Sotto ogni scadenza si possono aprire le registrazioni contabili e i loro movimenti. È una schermata di controllo per chi segue l'amministrazione e la contabilità: le scadenze non si compilano qui, nascono dai documenti.

## Dove si trova

Scheda **Contabilità** del menu principale, gruppo **Incassi**, pulsante **Incassi**.

## Come si lavora

1. Aprite **Incassi**: la voce **Incassi/Pagamenti** mostra tutte le scadenze in ordine di numero, senza filtri. Le colonne di importo hanno il simbolo dell'euro (€ 122,00); l'importo residuo no.
2. Cercate la scadenza con i filtri della griglia sulle colonne (per esempio **Stato Scadenza** o **Data Scadenza**), come descritto in "Comandi comuni degli elenchi".
3. Leggete **Importo Scadenza**, **Importo Incassato** e **Importo Residuo**: il residuo è sempre la differenza fra i primi due.
4. Per vedere la contabilità collegata, passate alla voce **Registrazioni** e poi a **Movimenti** nell'albero.

Per registrare un incasso non basta cambiare qui l'**Importo Incassato** (vedete "Cosa non fa questa schermata").

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, una dentro l'altra.

| Voce | Che cosa contiene |
|---|---|
| **Incassi/Pagamenti** | Le scadenze dei documenti contabili |
| **Registrazioni** (sotto **Incassi/Pagamenti**) | Le registrazioni contabili |
| **Movimenti** (sotto **Registrazioni**) | I movimenti della registrazione evidenziata: conto, sezione dare o avere, importo |

Non ci sono filtri sulla barra. Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Incassi/Pagamenti

L'elenco mostra tutti i dati della scadenza con un'etichetta ricavata dal nome del campo, quindi anche i riferimenti compaiono come numeri. Le colonne sono: **Id Scadenza**, **Id Documento** (numero interno del documento che l'ha generata), **Numero Rata**, **Data Scadenza**, **Importo Scadenza**, **Importo Incassato**, **Importo Residuo**, **Id Modalita Pagamento**, **Id Coordinata Bancaria**, **Stato Scadenza**, **Data Ultimo Sollecito**, **Numero Solleciti** e **Note**.

- **Stato Scadenza** lo decide il programma a ogni salvataggio: "Saldata" se l'incassato raggiunge l'importo, "Incassata in parte" se è maggiore di zero, "Insoluta" se non è incassato nulla e la data è passata, "Aperta" negli altri casi. Una scadenza "Annullata" resta tale e non viene ricalcolata (cambiando l'incassato resta "Annullata"); il suo **Importo Residuo** continua a mostrare la differenza, per esempio 61,00 su una scadenza annullata da 61,00 senza incassi. Il valore che scrivete a mano nello stato, quindi, conta solo per "Annullata".
- **Importo Residuo** è calcolato e non si modifica.
- L'importo incassato non può superare l'importo della scadenza: il programma lo rifiuta.
- Per ogni documento il numero di rata è unico: non si possono avere due rate 1 dello stesso documento.

![Come il programma decide lo Stato Scadenza](../immagini/COGE_Incassi/COGE_Incassi-g17_1.png?larghezza=434)

L'elenco ha i comandi comuni **Inserisci**, **Modifica** ed **Elimina**. Usateli con cautela: una scadenza inserita a mano non ha l'incasso né il movimento finanziario che la procedura di registrazione degli incassi crea insieme.

⚠️ **Elimina** cancella la scadenza senza passare dalla registrazione degli incassi. Quando un documento si ricalcola, il programma sostituisce da sé le scadenze senza incassi: non cancellate a mano scadenze di documenti in corso.

La scheda di una scadenza (pulsante di modifica o **Inserisci**) mostra i campi nell'ordine: **Id Scadenza**, **Id Documento**, **Numero Rata**, **Data Scadenza**, **Importo Scadenza**, **Importo Incassato**, **Importo Residuo** (grigio, non modificabile), **Id Modalita Pagamento**, **Id Coordinata Bancaria**, **Stato Scadenza**, **Data Ultimo Sollecito**, **Numero Solleciti**, **Note**.

![La scheda di una scadenza](../immagini/COGE_Incassi/COGE_Incassi-02.png)

Nella scheda di una scadenza nuova **Id Scadenza** lo assegna il programma: compare -1, in sola lettura. **Id Documento** è una tendina. Di norma però le scadenze nascono dai documenti e non si inseriscono a mano.

Se due scadenze hanno lo stesso documento e la stessa rata, il programma risponde "Violazione del vincolo di univocità UNQ1_COGE_DOCUMENTI_SCADENZE" con i campi duplicati. Se l'importo incassato supera quello della scadenza risponde "violazione della regola: CHECK(IMPORTO_INCASSATO <= IMPORTO_SCADENZA" (il messaggio è tecnico e tagliato): riducete l'importo.

### Cosa non fa questa schermata

Non ha pulsanti propri. L'incasso o il pagamento di una scadenza si registra con la procedura che crea il movimento finanziario e lo attribuisce alla scadenza (il programma rifiuta un importo superiore al residuo, con il messaggio "L'importo attribuito supera il residuo della scadenza."). Qui lo vedete solo riflesso nell'**Importo Incassato**.

## Registrazioni e Movimenti

**Registrazioni** mostra le registrazioni contabili con i campi: **Id Registrazione**, **Id Ente**, **Anno Esercizio**, **Numero Registrazione**, **Data Registrazione**, **Data Competenza**, **Id Causale**, **Descrizione**, dati IVA, **Stato Registrazione** (provvisoria, definitiva, consolidata), **Totale Dare**, **Totale Avere**, **Data Consolidamento** e **Note**. **Movimenti** mostra, per la registrazione evidenziata, i movimenti: **Numero Movimento**, **Id Conto**, **Sezione**, **Importo**, descrizione, centro di costo, aliquota e imponibile.

**Registrazioni** non dipende dalla scadenza evidenziata: mostra sempre tutte le registrazioni, qualunque scadenza scegliate sopra (non c'è un legame fra le due). **Movimenti** invece segue la registrazione evidenziata. I tre elenchi stanno nella stessa finestra, uno sotto l'altro (Registrazioni e Movimenti in basso, affiancati); la scelta nell'albero si limita a evidenziare la voce.

![Scadenze, registrazioni e movimenti nella stessa finestra](../immagini/COGE_Incassi/COGE_Incassi-01.png)

La scheda di una registrazione mostra **Id Registrazione**, **Id Ente**, **Anno Esercizio**, **Numero Registrazione**, le date, **Id Causale**, **Descrizione**, i dati IVA, **Stato Registrazione**, i totali e **Data Consolidamento**.

![La scheda di una registrazione consolidata](../immagini/COGE_Incassi/COGE_Incassi-03.png)

Quella di un movimento mostra **Id Registrazione Movimento**, **Numero Movimento**, **Id Conto**, **Id Soggetto**, **Sezione** (Dare o Avere), **Importo**, **Saldo** (grigio), la descrizione, **Id Destinazione**, **Centro Di Costo**, **Id Aliquota Iva**, **Imponibile**, **Imposta** e **Id Fonte**.

![La scheda di un movimento](../immagini/COGE_Incassi/COGE_Incassi-04.png)

Per lavorare sulle registrazioni c'è la schermata **Registrazioni Contabili**, più adatta. Se le modificate da qui, valgono le stesse regole:

- Una registrazione **consolidata** non si modifica né si elimina.
- Una registrazione che non è provvisoria deve quadrare: il totale dare deve essere uguale al totale avere.
- I movimenti di una registrazione che non è provvisoria non si modificano.
- Un conto che non accetta movimenti diretti non si può usare in un movimento.
- Un movimento ha importo maggiore di zero e il suo numero è unico nella registrazione.

⚠️ Se cambiate dalle registrazioni in questa schermata un dato di una registrazione già esportata verso il gestionale contabile, il gestionale non lo sa: correggete le registrazioni dalla schermata dedicata e in accordo con chi cura la contabilità.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "La registrazione e' consolidata: non si puo' modificare ne' eliminare." | La registrazione è in stato consolidata | Non si può cambiare; correggetela con una nuova registrazione |
| "La registrazione non quadra: il totale dare e' diverso dal totale avere." | Avete salvato una registrazione non provvisoria con dare e avere diversi | Fate quadrare i totali oppure lasciatela provvisoria |
| "Il conto indicato non accetta movimenti diretti." | Il conto scelto nel piano dei conti non è abilitato ai movimenti | Scegliete un conto che accetta movimenti |
| "I movimenti di una registrazione definitiva non sono modificabili." | La registrazione non è più provvisoria | Rivolgetevi a chi cura la contabilità: i movimenti si cambiano solo finché la registrazione è provvisoria |

L'importo incassato superiore all'importo della scadenza è rifiutato con un messaggio tecnico: in quel caso l'importo va ridotto.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per la schermata Incassi: se la cartella "COGE_Incassi" è vuota, non ne sono state predisposte. Gli elenchi si esportano con **Excel** ed **Esporta**, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Registrazioni Contabili** e **Fatture Elettroniche**, da cui nascono documenti e registrazioni.
- **Gateway Contabile**, per passare la prima nota al gestionale.
