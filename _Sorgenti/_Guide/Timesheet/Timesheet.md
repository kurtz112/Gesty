# Timesheet

La schermata **Timesheet** dovrebbe mostrare, per una persona e un periodo, le ore rilevate una per riga, con progetto, tipo di incarico, orario, studente e servizio erogato, e i totali delle ore attribuite e rilevate: gli stessi dati del **Time Report**, la stampa delle ore di una persona. Così com'è oggi, però, la schermata non offre il modo di scegliere la persona e il periodo, e l'elenco si apre vuoto, con la scritta "<nessun dato da visualizzare>".

Per stampare o controllare le ore di una persona usate le schermate indicate in **Come si lavora**.

## Dove si trova

Scheda **Risorse** del menu principale, gruppo **Attività**, pulsante **Timesheet**. Nello stesso gruppo ci sono **Rilevamento Ore** e **Analisi Rilevamenti**.

## Come si lavora

Il timesheet di una persona si ottiene oggi da altre schermate:

1. Per stampare le ore di una persona in un periodo, aprite **Rilevamento Ore**, evidenziate in **Riepilogo Ore** una riga di quella persona e premete **Stampa** della barra superiore: la finestra "Reports" mostra la cartella **Rilevamento Ore** con il solo **Time Report**.
2. Per i fogli mensili del timesheet in Excel (un foglio per progetto, per giorno o per attività) partite dalla scheda personale della risorsa.
3. Per vedere le ore di tutti, sommate per mese e progetto, usate **Analisi Rilevamenti**.

## Come è fatta la schermata

![La schermata Timesheet all'apertura](../immagini/Timesheet/Timesheet-01.png)

A sinistra c'è l'albero delle voci, con una sola voce: **Time Report**. Non ci sono voci dipendenti né filtri nella barra. L'elenco si apre vuoto.

Per i comandi uguali in tutto il programma vedete **Barra superiore**, **Comandi comuni degli elenchi** e **Comandi comuni della scheda**.

## Time Report

L'elenco non è personalizzato e mostra i dati con il nome ricavato dal dato. Le colonne sono:

| Colonne | Che cosa contengono |
|---|---|
| **Id Risorsa**, **Nominativo O Ragione Sociale** | La persona |
| **Id Progetto**, **Desc Completa Progetto**, **Tipo Incarico** | Progetto e tipo di attività del rilevamento |
| **Data**, **Ora Inizio**, **Ora Fine**, **Ore**, **Supplenza** | Il rilevamento |
| **Id Piano Personalizzato**, **Id Studente**, **Nominativo Studente**, **Servizio Erogato** | Lo studente e il servizio, per i progetti con piani personalizzati |
| **Materia**, **Descrizione Attivita** | Che cosa è stato fatto |
| **Totale Ore Attribuite**, **Totale Ore Rilevate** | Le ore degli incarichi della persona su quel progetto e tipo, e la somma delle ore stampate |
| **Senza Incarico** | Spuntata per le ore registrate senza un incarico: restano nel timesheet, ma non si possono convalidare |
| **Denominazione Ente**, **Denominazione Ente Estesa**, **Logo Intestazione**, **Logo Footer**, **Citta**, **Direttore**, **Timbro**, **Firma Come**, **Raggruppamento** | Dati per l'intestazione e la firma della stampa: nell'elenco non servono |

Nel timesheet entrano tutte le ore rilevate della persona, convalidate o no, con o senza incarico, così come sono registrate: due rilevamenti che si sovrappongono sono contati tutti e due. Le ore sono sempre quelle svolte dalla persona, non quelle che ha registrato per altri.

Nella barra dell'elenco ci sono i pulsanti di navigazione, **Inserisci** e **Aggiorna**; non ci sono **Modifica**, **Elimina** né **Elabora**, quindi non c'è modo di indicare persona e periodo. **Inserisci** compare, ma non usatelo: l'elenco è calcolato dal programma sulle ore registrate in **Rilevamento Ore**, e le ore non si scrivono da qui.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" sulla cartella **Timesheet**, che è vuota: il pulsante **Anteprima** resta spento. Per stampare il **Time Report** di una persona usate **Rilevamento Ore** (vedete **Come si lavora**). L'elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in **Comandi comuni degli elenchi**.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. L'amministratore può nascondere il pulsante **Timesheet** a singoli utenti con le **Politiche Accessi** (vedete **Barra superiore**).

## Vedi anche

- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
- **Rilevamento Ore**, dove le ore si registrano e da cui si stampa il **Time Report** di una persona.
- **Analisi Rilevamenti**, per le ore di tutti sommate per anno formativo e mese.
- **Risorse**, per gli incarichi e la convalida delle ore.
