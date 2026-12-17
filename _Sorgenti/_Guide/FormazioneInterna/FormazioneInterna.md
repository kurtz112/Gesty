# Formazione Interna

In **Formazione Interna** si consultano le ore di formazione interna degli apprendisti, cioè la formazione svolta in azienda con il tutor aziendale. Queste ore non si scrivono qui: arrivano con l'importazione dei file GRS, una riga per lezione. La schermata serve a controllare, progetto per progetto, quali presenze sono arrivate e quali risultano non valide. La usa di solito chi in segreteria segue i progetti di apprendistato e la rendicontazione.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Interventi**, pulsante **Formazione Interna**.

Le presenze arrivano dalla schermata **Import/Export GRS**, quando si elabora un file che contiene righe con tipologia "FORMAZIONE INTERNA".

## Come si lavora

1. Importate ed elaborate il file GRS dalla schermata **Import/Export GRS**.
2. Aprite **Formazione Interna**: la voce **Presenze Formazione** elenca i progetti che hanno almeno una presenza di formazione interna. Scegliete ente e anno formativo con i filtri della barra.
3. Evidenziate un progetto: sotto compare **Presenze**, con le lezioni di ogni apprendista.
4. Aprite **Presenze Non Valide** per vedere le presenze che risultano non valide.
5. Controllate le presenze non valide prima della rendicontazione: se manca il codice fiscale del tutor e lo conoscete, scrivetelo in **Codice Fiscale Tutor** dalle **Presenze** del progetto. Per la formazione interna il codice è facoltativo e una presenza senza codice è valida.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci.

| Voce | Che cosa contiene |
|---|---|
| **Presenze Formazione** | I progetti con presenze di formazione interna, in ordine di nome. Sotto l'elenco compare **Presenze**, con le presenze del progetto evidenziato |
| **Presenze Non Valide** | Le presenze di formazione interna che risultano non valide, di tutti i progetti |

**Presenze** non è una voce dell'albero: cambia con il progetto evidenziato.

Sopra **Presenze Formazione** e **Presenze Non Valide** ci sono i filtri **Ente** e **Anno Formativo**. All'apertura propongono l'ente di lavoro e l'anno formativo in corso; nelle tendine ci sono anche "Tutti" e gli altri enti e anni.

![Formazione Interna con il progetto evidenziato e le sue presenze](../immagini/FormazioneInterna/FormazioneInterna-01.png)

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Presenze Formazione

L'elenco mostra i dati principali del progetto: numero e denominazione, descrizione completa, ente, responsabile, coordinatore, referente di segreteria, CUP, date di inizio, fine e rendicontazione, ore attribuite, rilevate e residue, percentuale di completamento, partecipanti attesi ed effettivi, centro di costo. Un progetto compare qui solo se ha almeno una presenza di formazione interna: un progetto appena creato non c'è.

L'elenco è di sola consultazione: non ha **Inserisci** né **Elimina**. Con **Modifica** si apre una scheda breve del progetto, tutta in sola lettura: **Progetto**, **Ente**, **Anno Formativo**, **Data Inizio**, **Data Fine**, **Responsabile** e **Coordinatore**. I progetti si creano e si modificano nella schermata **Progetti**.

## Presenze

Le presenze del progetto evidenziato, ordinate per apprendista, data e ora. Per ogni lezione l'elenco riporta l'apprendista, il piano formativo, il corso e l'identificativo della dote, la tipologia, materia e contenuti, la sede fisica o virtuale, il **Codice Fiscale Tutor**, la spunta **Valida**, data, ora di inizio, durata e ora di fine, i minuti di assenza, lo stato della presenza con le spunte **Presente**, **Assente**, **Giustificato**, **Da Giustificare** e **Calcolare**, e le ore di presenza, di assenza e di assenza giustificata.

- Le presenze importate da GRS sono tutte "PRESENTE", con zero minuti di assenza e con **Calcolare** spuntato.
- Le ore di presenza e di assenza le calcola il programma dalla durata e dallo stato, e contano solo se **Calcolare** è spuntato.
- **Valida** è spuntata quando la presenza ha il codice fiscale del tutor, o quando per la sua tipologia il codice è facoltativo, come per la formazione interna.

Sulla barra di **Presenze** c'è **Modifica**, senza **Inserisci** né **Elimina**: le presenze arrivano dall'importazione GRS. La scheda di una presenza mostra l'apprendista, il piano formativo, il **Codice Fiscale Tutor**, data, ora di inizio, durata e ora di fine, minuti di assenza, ore di presenza, tipologia, stato della presenza, sede, materia, contenuti, ore di assenza e di assenza giustificata, con le spunte **Calcolare** e **Valida**. Si può scrivere solo il **Codice Fiscale Tutor**: tutto il resto è in sola lettura. Quando confermate, il programma aggiorna la spunta **Valida** e il tutor aziendale collegato. Se aprite la scheda solo per guardarla, chiudetela con **Annulla**.

![Scheda di una presenza di formazione interna](../immagini/FormazioneInterna/FormazioneInterna-02.png)

## Presenze Non Valide

Elenco di sola consultazione, senza **Inserisci**, **Modifica** ed **Elimina**: le presenze non valide si sistemano da **Presenze** del progetto, scrivendo il **Codice Fiscale Tutor**, non da qui. L'elenco mostra, in colonne leggibili, **Progetto**, **Anno Formativo**, **Allievo**, **Motivo** ("Manca il codice fiscale del docente/tutor"), **Data Lezione**, **Ora Inizio**, **Ora Fine**, **Codice Fiscale Allievo** e **Codice Fiscale Tutor**. La scheda della presenza è impaginata e in sola lettura, con gli stessi dati più l'ente.

![Presenze Non Valide](../immagini/FormazioneInterna/FormazioneInterna-03.png)

![Scheda di una presenza non valida, con il motivo](../immagini/FormazioneInterna/FormazioneInterna-04.png)

Il programma controlla la validità ogni volta che la presenza viene scritta. Per le ore di formazione interna il codice fiscale del tutor è facoltativo (comunicato regionale del 23/11/2026, anno formativo 2026/2027): la presenza è valida anche senza. Il codice resta obbligatorio solo per le tipologie per le quali la Regione lo richiede. Le presenze non valide restano nel progetto, si vedono in **Presenze** e in genere non vengono esportate verso GRS. Fanno eccezione le presenze di formazione interna con lezione dal 01/09/2026 rimaste non valide solo perché importate senza codice prima di questa regola: partono comunque, senza bisogno di correggerle.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| Rifiuto che cita il permesso **SIUF.ModificaPresenzeTrasmesse**, con "Autorizzazione necessaria per questa operazione." | Avete provato a cambiare una presenza in un periodo del progetto già trasmesso con successo a SIUF. | Se la correzione è davvero necessaria, chiedetela a chi ha il permesso. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con la cartella **FormazioneInterna**: se è vuota, non ci sono stampe predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

La schermata non ha voci o pulsanti riservati. Le modifiche alle presenze di un periodo già trasmesso a SIUF richiedono il permesso **SIUF.ModificaPresenzeTrasmesse**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Import/Export GRS**, da cui arrivano le presenze di formazione interna.
- **Progetti**, per gestire i progetti di apprendistato.
- **Sostegno**, per le ore di sostegno, che l'importazione GRS può creare dallo stesso file.
