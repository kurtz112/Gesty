# Firma Documenti

**Firma Documenti** mostra l'elenco dei documenti che potrebbero essere mandati in firma elettronica e che non hanno ancora una versione firmata: oggi i contratti dei collaboratori e gli incarichi di massima. È una schermata di sola consultazione e, nella versione attuale del programma, non è ancora una schermata di lavoro: non ha il pulsante **Firma** e non manda nulla in firma. Chi vuole mandare in firma un contratto, approvarlo o seguire una pratica già partita lavora in altre schermate (vedete "Dove si lavora davvero"). La apre di solito chi, in segreteria o in amministrazione, cura i contratti, per controllare quali documenti non sono ancora firmati.

## Dove si trova

Scheda **Documentazione** del menu principale, gruppo **Motori Documentali**, pulsante **Firma Documenti**. Nello stesso gruppo trovate **Registro Firma**, **Registro Protocollo** e **Registro Conservazione**.

Appena premete il pulsante compare il messaggio "Modulo in valutazione.": premete **OK** e la schermata si apre. La finestra si intitola "Firma Elettronica".

## Come si lavora

1. Aprite **Firma Documenti**, premete **OK** al messaggio: compare l'unica voce, **File Da Firmare**, con l'elenco dei documenti, dal più recente.
2. Leggete l'elenco per sapere quali documenti non hanno ancora una versione firmata. Per ordinare, filtrare o esportare l'elenco usate i comandi descritti in **Comandi comuni degli elenchi**.
3. Per mandare in firma un documento, per seguire una pratica o per vedere perché un documento è ancora in elenco passate alle schermate indicate qui sotto: da questa non si può fare nessuna delle tre cose.

## Dove si lavora davvero

| Che cosa volete fare | Dove |
|---|---|
| Mandare in firma un contratto | Dall'anteprima della stampa del contratto, pulsante **Firma**: vedete la guida **Contratti** |
| Approvare, respingere, inviare o annullare una pratica di contratto, o controllarne lo stato | **Contratti** (voci **Contratti Da Approvare**, **Contratti Da Inviare**, **Elenco Contratti**) |
| Vedere tutte le pratiche di firma e il loro stato | **Registro Firma** |

## Come è fatta la schermata

![L'elenco dei documenti da firmare](../immagini/DocumentazioneFirmaElettronica/DocumentazioneFirmaElettronica-01.png)

A sinistra c'è l'albero, con la sola voce **File Da Firmare**. Non ci sono altri elenchi sotto né filtri propri. La barra superiore ha **Stampa**, **Aggiorna** e **Chiudi**, come tutte le schermate: vedete **Barra superiore**. Non c'è nessun pulsante **Firma**, né nella barra superiore né sopra l'elenco. Tutta la schermata ha uno sfondo verde chiaro, diverso dalle altre.

### File Da Firmare

L'elenco ha una riga per ogni documento originale (non una copia firmata o una ricevuta) che rispetta tutte queste condizioni:

- il suo tipo di allegato è fra quelli predisposti per la firma: oggi **Contratto** e **Incarico di Massima**;
- non è annullato né eliminato;
- non ha una versione firmata valida.

Le righe sono ordinate dalla data di inserimento più recente; i documenti si caricano a blocchi di cento, quindi con molti documenti l'elenco si completa scorrendo o premendo **Ultimo**.

Le colonne sono cinque: **Id Object File** (il numero del file), **Oid** (il numero dell'oggetto a cui è allegato, per esempio il contratto: è un numero, non un nome), **Tipo Allegato**, **Nome File Originale** (tipicamente "Contratto.pdf") e **Data Inserimento**. Non c'è la colonna di chi ha inserito il documento.

Il fatto che un documento sia in elenco non vuol dire che nessuno l'abbia ancora mandato in firma. L'elenco guarda solo se esiste una versione firmata: un documento la cui pratica di firma è appena nata, in attesa di approvazione, inviata, respinta o scaduta compare comunque. Per sapere a che punto è la pratica usate **Contratti** o **Registro Firma**. Un documento firmato esce dall'elenco quando il programma ha scaricato dal servizio di firma il contratto firmato: finché non lo ha fatto (per un contratto inviato, finché non premete **Aggiorna Stato** in **Contratti**) resta in elenco.

![Quando un documento compare in File Da Firmare e quando ne esce](../immagini/DocumentazioneFirmaElettronica/DocumentazioneFirmaElettronica-d1.png?larghezza=567)

Sopra l'elenco ci sono solo i pulsanti di scorrimento e **Aggiorna**: **Inserisci**, **Modifica** ed **Elimina** non ci sono, perché questi documenti sono gli allegati dei contratti e degli incarichi e questa schermata non serve a cambiarli o a toglierli.

Per i comandi dell'elenco (filtri, ordinamento, esportazione) vedete **Comandi comuni degli elenchi**.

## Se il programma rifiuta

Questa schermata non ha controlli propri e non mostra messaggi di rifiuto. I messaggi che si incontrano mandando in firma un contratto (collaboratore senza e-mail o telefono, nessun servizio di firma configurato per l'ente, incarico già iniziato, pratica già esistente) compaiono in altre schermate e sono spiegati nella guida **Contratti**. L'unico messaggio all'apertura è "Modulo in valutazione.", che si chiude con **OK**.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con la cartella **DocumentazioneFirmaElettronica**, dove compaiono le stampe predisposte, se ce ne sono. L'elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in **Comandi comuni degli elenchi**.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio: il pulsante **Firma Documenti** compare anche a un utente senza diritti di amministratore. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le **Politiche Accessi**. I permessi sulla firma (visualizzare, validare e approvare le firme) riguardano le anteprime di stampa e le altre schermate, non questa.

## Vedi anche

- **Contratti**, dove si approvano, si inviano e si seguono le pratiche di firma dei contratti.
- **Registro Firma**, con tutte le pratiche di firma e il loro stato.
- **Barra superiore**, **Comandi comuni degli elenchi**, **Comandi comuni della scheda**.
