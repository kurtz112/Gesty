# Analisi Rilevamenti

**Analisi Rilevamenti** mostra tutte le ore rilevate nel programma, di tutte le persone e da qualunque canale siano arrivate (segreteria, docenti, orario delle lezioni, importazioni), in due forme: un elenco, una riga per rilevamento, e una tabella riassuntiva che somma le ore per anno formativo e mese. Serve a chi coordina i progetti o controlla il lavoro del personale per rispondere a domande come "quante ore ha fatto questa persona a ottobre?" o "quante ore sono state rilevate su questo progetto nell'anno?".

È una schermata di sola consultazione: le ore non si inseriscono, non si correggono e non si convalidano da qui.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Attività**, pulsante **Analisi Rilevamenti**. Nello stesso gruppo ci sono **Rilevamento Ore**, dove le ore si registrano, e **Timesheet**.

## Come si lavora

1. Aprite **Analisi Rilevamenti**: compare l'elenco delle ore dell'anno formativo in corso per l'ente predefinito.
2. Scegliete con i filtri della barra **Anno Formativo**, **Ente** e, se serve, **Area Riferimento**.
3. Per cercare righe precise usate i filtri sulle colonne, per esempio su **Nominativo O Ragione Sociale** o **Denominazione Progetto** (vedete **Comandi comuni degli elenchi**).
4. Per i totali passate alla scheda della tabella riassuntiva: le ore sono sommate per anno formativo e mese.
5. Per portare i dati fuori dal programma usate **Excel** o **Esporta** dal menu del tasto destro.

## Come è fatta la schermata

![Analisi Rilevamenti sull'elenco, con i tre filtri nella barra](../immagini/AnalisiRilevamenti/AnalisiRilevamenti-01.png)

Non c'è l'albero delle voci a sinistra. La schermata ha due schede in alto, che mostrano gli stessi dati in due modi:

| Scheda | Che cosa contiene |
|---|---|
| **Elenco Rilevamenti** | L'elenco intitolato **Timesheet**: una riga per ogni rilevamento, con i filtri nella barra |
| **Analisi Rilevamenti** | La tabella riassuntiva (pivot) intitolata **Analisi**, sulle stesse ore |

I filtri sono nella barra dell'elenco e valgono per tutte e due le schede:

| Filtro | Valore all'apertura | Effetto |
|---|---|---|
| **Area Riferimento** | **Tutti** | Solo i progetti dell'area scelta |
| **Anno Formativo** | L'anno formativo in corso | Solo le ore con la data dentro quell'anno formativo |
| **Ente** | L'ente predefinito | Solo le ore dei progetti di quell'ente |

L'anno formativo è quello della **data delle ore**, non quello del progetto: le ore di settembre di un progetto dell'anno precedente compaiono nell'anno nuovo. Per vedere tutto, scegliete il valore vuoto nei filtri.

Per i comandi uguali in tutto il programma vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

## Elenco Rilevamenti

L'elenco non ha **Inserisci**, **Modifica** né **Elimina**: è solo da consultare. Non è personalizzato e mostra 36 colonne con il nome ricavato dal dato: **Id Rilevamento Ore**, **Anno Formativo Desc**, **Data**, **Anno**, **Mese**, **Mese Str**, **Ora Inizio**, **Ora Fine**, **Ore**, **Id Risorsa**, **Nominativo O Ragione Sociale**, **Id Progetto**, **Codice Regionale**, **Denominazione Progetto**, dati del corso, dell'ente e della sede, **Elenco Settori**, **Ambito Inserimento**, **Tipologia Incarico**, **Codice Mansione**, dati dell'incarico, dello studente e del servizio erogato (per i piani personalizzati), **Descrizione Attivita**, **Materia**, **Contenuti** e tre spunte:

| Spunta | Significato |
|---|---|
| **Verificare** | Il rilevamento è segnato da verificare |
| **Validata** | Le ore sono state convalidate in **Risorse** e non si correggono più |
| **Fatturata** | Le ore sono state segnate come fatturate |

Le colonne sono molte: con **Colonne...** del menu del tasto destro tenete solo quelle che vi servono e salvate la disposizione.

L'elenco contiene le ore di tutti, anche quelle senza incarico e quelle non convalidate. Non mostra compensi né costi. L'area di riferimento non ha una colonna nell'elenco: si filtra solo dalla barra.

## Analisi Rilevamenti

![La tabella riassuntiva delle ore per anno formativo e mese](../immagini/AnalisiRilevamenti/AnalisiRilevamenti-02.png)

La tabella riassuntiva somma le **Ore** in colonne per **Anno Formativo Desc** e **Mese Str** (il numero del mese seguito dal nome, così i mesi restano in ordine). Gli altri dati, come **Denominazione Progetto**, **Nominativo O Ragione Sociale**, **Ente**, **Sede**, **Area Riferimento**, **Tipo Incarico** e **Anno**, stanno all'apertura nell'area dei filtri, in alto: si trascinano nella tabella per farne righe. All'apertura l'area delle righe è vuota, quindi la tabella mostra solo i totali per anno e mese.

La tabella si carica solo quando aprite la sua scheda: tornando all'elenco smette di aggiornarsi, così l'elenco resta veloce. Se cambiate i filtri, ritornate sulla scheda della tabella per vederne l'effetto. La tabella somma solo le righe che l'elenco mostra: se nell'elenco avete messo un filtro su una colonna, anche la tabella ne tiene conto.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Incolonna**, **Espandi**, **Riduci** | Le tre icone della barra della tabella: adattano le colonne, aprono o chiudono tutti i gruppi | Nessuna | Sempre |
| **Campi...** | Apre l'"Elenco campi tabella pivot", per scegliere quali dati compaiono nella tabella | Nessuna | Sempre |
| **Filtro per valore**, **Filtri avanzati...**, **Elimina filtri** | Come negli elenchi | F3, F4, Ctrl+Backspace | Sempre |
| **Solo questo valore**, **Escludi questo valore** | Filtrano la tabella sul valore della cella | Nessuna | Sempre |
| **Excel** | Porta la tabella in Excel | Nessuna | Sempre |

Nella barra della tabella ci sono anche i pulsanti di navigazione e **Aggiorna**. Non ci sono comandi per salvare o ripristinare la disposizione della tabella.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" sulla cartella **AnalisiRilevamenti**: oggi è vuota e il pulsante **Anteprima** resta spento, perché per questa schermata non sono state preparate stampe. L'elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in **Comandi comuni degli elenchi**.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Chi apre la schermata vede le ore di tutte le persone e di tutti i progetti dell'ente scelto: se nel vostro ente questi dati vanno riservati, l'amministratore può nascondere il pulsante **Analisi Rilevamenti** a singoli utenti con le **Politiche Accessi** (vedete **Barra superiore**).

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
- **Rilevamento Ore**, dove le ore si registrano e si correggono.
- **Risorse**, dove le ore si convalidano e si controllano le ore non convalidate (**Ore Non Validate**).
- **Timesheet** e il **Time Report**, per stampare le ore di una persona.
