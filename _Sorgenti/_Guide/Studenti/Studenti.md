# Destinatari Corsi

In **Destinatari Corsi** c'è la scheda di ogni allievo dell'ente (studente, apprendista, destinatario di un servizio): i dati anagrafici, le iscrizioni ai progetti con le loro date, i genitori o tutori, le autorizzazioni firmate, i bisogni educativi, gli attestati di sicurezza, i tirocini, le presenze, i conti correnti per le indennità, i pagamenti e i documenti allegati. Da qui si registra un allievo nuovo con una procedura guidata, lo si iscrive a un progetto, si rettifica la data d'iscrizione e si registra il ritiro. La usa di solito la segreteria didattica; tutor e coordinatori la consultano per avere il quadro di un allievo.

I dati anagrafici sono gli stessi della schermata **Anagrafiche**: una persona compare una volta sola nell'anagrafe dell'ente, e correggere qui un indirizzo lo corregge anche per gli altri ruoli della stessa persona.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Studenti**, pulsante **Destinatari Corsi**. La finestra si intitola "Studenti/Destinatari Corsi".

## Come si lavora

1. Per un allievo nuovo premete **Inserimento Studente** sopra l'elenco **Studenti**: si apre la procedura guidata "Inserimento Studente", che raccoglie in una volta anagrafica, genitori, prima iscrizione, bisogni educativi, lingue, esperienze, conti correnti e allegati (vedete "La procedura Inserimento Studente"). Alla fine l'elenco mostra solo l'allievo appena registrato, con il filtro "Id Studente Uguale a" il suo numero.

![L'elenco Studenti filtrato su un allievo di prova, con Progetti/Corsi e Agevolazioni](../immagini/Studenti/Studenti-01.png)
2. Per un allievo già registrato cercatelo nell'elenco **Studenti** con i filtri della griglia, evidenziatelo e scegliete nell'albero a sinistra la voce che vi interessa: l'elenco della voce mostra i dati di quell'allievo.
3. Per iscriverlo a un altro progetto aprite la voce **Progetti/Corsi**, premete **Inserisci** e compilate la scheda dell'iscrizione con **Progetto** e **Data Iscrizione**.
4. Se l'iscrizione è partita da un giorno diverso da quello registrato, evidenziatela e premete **Rettifica Data Iscrizione**; se l'allievo lascia il corso, premete **Registra Ritiro Studente**. Tutti e due partono dalla data già presente sull'iscrizione, non da quella di oggi. Il programma adegua da solo le presenze del registro collettivo (vedete "Che cosa succede alle presenze").
5. Completate la scheda dell'allievo con le altre voci (genitori, autorizzazioni, allegati...) quando arrivano i documenti.

![Il percorso dell'allievo: inserimento, iscrizione, rettifica e ritiro](../immagini/Studenti/Studenti-g17_1.png?larghezza=378)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci. La voce principale è **Studenti**, l'elenco di tutti gli allievi; tutte le voci rientrate sotto di lei mostrano i dati dell'allievo evidenziato e cambiano quando cambiate riga. Le voci dei gruppi **Elenchi/Riepiloghi** e **Import** invece riguardano tutti gli allievi.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| | **Studenti** | Tutti gli allievi, in ordine di nominativo |
| sotto **Studenti** | **Progetti/Corsi** | Le iscrizioni dell'allievo ai progetti. Sotto: **Agevolazioni**, **Rette**, **Valutazioni**, **Personalizzazioni**, **Preferenze Di Tirocinio**, **Accessi A Istituzioni**, che dipendono dall'iscrizione evidenziata |
| sotto **Studenti** | **Genitori/Tutor/Affidatari** | Genitori, tutori e affidatari dell'allievo, con i loro allegati |
| sotto **Studenti** | **Bisogni Educativi Speciali**, **Certificazioni ATS**, **Scuole Provenienza** | Bisogni educativi certificati, certificazioni dell'ATS, scuola di provenienza e licenza media |
| sotto **Studenti** | **Attestati Sicurezza** | Gli attestati del corso sulla sicurezza dei lavoratori, con i loro allegati |
| sotto **Studenti** | **Tirocini** | I tirocini dell'allievo, con presenze e allegati |
| sotto **Studenti** | **Registro Presenze**, **Assenze (old)**, **Presenze (old)**, **Riepilogo Sostegno** | Le presenze dell'allievo, nella forma attuale e in quella dei registri precedenti |
| sotto **Studenti** | **Lingue Conosciute**, **Esperienze/Interessi**, **Esiti Occupazionali**, **Disp. Orari Contratto** | Il profilo lavorativo dell'allievo |
| sotto **Studenti** | **Conti Correnti** | I conti su cui versare le indennità |
| sotto **Studenti** | **Pagamenti** | I pagamenti fatti dall'allievo |
| sotto **Studenti** | **Allegati** | I documenti personali dell'allievo |
| **Elenchi/Riepiloghi** | **Elenco Corsi Attivi** | Tutte le iscrizioni in corso oggi |
| **Elenchi/Riepiloghi** | **Elenco Presenze** | Tutte le presenze di un anno formativo |
| **Import** | **Sidi**, **Spaggiari**, **Domande Iscrizione** | I file degli allievi ricevuti dal SIDI, dal registro Spaggiari e dalle domande d'iscrizione online |

Sopra l'elenco **Studenti** c'è il filtro **Stato Copertura**, sullo stato della formazione sulla sicurezza: **Tutti**, "Nessun attestato", "Coperto da corso interno", "Coperto da attestato esterno", "Coperto ma entro 6 mesi dalla scadenza", "Attestato scaduto (oltre 5 anni)". All'apertura è su **Tutti**.

Sopra **Elenco Presenze** c'è il filtro **Anno Formativo**, che all'apertura propone l'anno formativo in corso. L'elenco però si apre vuoto, con un titolo che chiede di premere **Aggiorna**: le presenze di un anno sono molte, e vengono lette solo quando lo chiedete.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Studenti

L'elenco mostra **Id Studente**, **Nominativo**, **Codice Fiscale**, **Data Nascita**, **Eta**, **Luogo Nascita**, **Sesso**, **Residenza**, **Telefono 1**, **E Mail**, **Codice Sidi**, **Desc Titolo Di Studio**, **Elenco Progetti Attivi**, **Stato Copertura Sicurezza** e **Data Scadenza Sicurezza**. Le altre colonne, molte, sono nascoste e si mostrano con **Colonne...** del menu del tasto destro.

### La scheda dell'allievo

La scheda, intitolata "Studente/Destinatario Corsi", si apre in una finestra con **Modifica** o con il doppio clic. In alto ci sono la foto e i riquadri **Aut. Uso Immagine** e **Inf. Privacy**, ognuno con la spunta nel titolo; seguono **ID**, **Utente Sistema**, **Nominativo**, **Studente/Destinatario Corsi** e gli altri riquadri (contatti, residenza, domicilio, altre informazioni). La barra della scheda ha anche **Inserimento Studente** e **Crea Utenti Sistema**.

![La scheda di un allievo di prova](../immagini/Studenti/Studenti-04.png)

Sono obbligatori **Cognome**, **Nome**, **Codice Fiscale** e **Telefono 1**. **Aut. Al Giorno** ha già il valore 31/12/9999 e non ferma il salvataggio, anche senza autorizzazione all'uso delle immagini.

- **Codice Fiscale**: appena lo scrivete il programma ne controlla il carattere finale e, se è valido, ne ricava sesso, data e luogo di nascita. Un codice sbagliato viene segnalato subito con "Codice fiscale non valido:" seguito dal codice; se lo confermate, il programma lo rifiuta con il messaggio completo (vedete "Se il programma rifiuta").
- **Id Studente**, **User Id**, **User Name**, **Codice Import**, **Eta**, **Maggiorenne** e **Cittadinanza** si compilano da soli e non si scrivono a mano. **User Name** si riempie quando all'allievo viene creato un utente (vedete **Crea Utenti Sistema**).
- **Inf. Privacy** e **Aut. Uso Immagine**: spuntandole, compilate anche le date. Con **Aut. Uso Immagine** spuntata, **Aut. Dal Giorno** è obbligatoria.
- **Elenco Progetti Attivi** riassume le iscrizioni in corso; si aggiorna da solo dalle iscrizioni.
- I campi del riquadro **Studente/Destinatario Corsi** (patologie, allergie, intolleranze e i comportamenti da tenere, invalidità, legge 104, presa in carico da altri servizi, note) riguardano solo l'allievo e non compaiono negli altri ruoli della persona.

⚠️ I campi anagrafici sono condivisi con gli altri ruoli della persona (per esempio se l'allievo è anche figlio di un dipendente, o è stato candidato): una correzione qui vale ovunque.

### Pulsanti dell'elenco Studenti

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Inserimento Studente** | Apre la procedura guidata "Inserimento Studente". Alla fine l'elenco mostra solo l'allievo registrato; per tornare a tutti togliete il filtro della griglia. | Nessuna | Sempre |
| **Crea Utenti Sistema** | Crea un utente di Gesty per gli allievi selezionati che non lo hanno ancora, dopo la domanda "Si desidera generare gli utenti di sistema?". Il nome utente è l'iniziale del nome seguita dal cognome, in maiuscolo, senza spazi né apostrofi (per esempio MROSSI per Mario Rossi). Gli allievi che hanno già un utente vengono saltati. Una finestra mostra l'avanzamento e permette di interrompere. | Nessuna | Nell'elenco, con una o più righe selezionate |

Se nessuno degli allievi selezionati è senza utente, compare "Nessuno studente selezionato.".

Il pulsante c'è anche nella barra della scheda dell'allievo. Se l'allievo ha già un utente compare "Utente già generato per lo studente selezionato.".

L'utente nasce attivo, con la mail dell'allievo (quella dell'ente se c'è) e con la password iniziale prevista dall'ente.

⚠️ **Elimina** su un allievo cancella la scheda di allievo e, se la persona non ha altri ruoli nell'ente, anche la sua anagrafica. Un allievo che ha iscrizioni, presenze, pagamenti, tirocini o altri dati collegati non si elimina: il programma rifiuta l'eliminazione. Usatelo solo per le schede inserite per errore.

## La procedura Inserimento Studente

La procedura guidata si apre con **Inserimento Studente**, in una finestra intitolata "Inserimento Studente", e va avanti per pagine. In basso ci sono **Indietro**, **Continua** (sull'ultima pagina diventa **Conferma**), **Annulla** e **Guida**.

![La prima pagina della procedura Inserimento Studente](../immagini/Studenti/Studenti-02.png)


| Pagina | Che cosa si compila |
|---|---|
| **Inserimento Studente** | Nominativo, codice fiscale, contatti, residenza e domicilio. **Cognome**, **Nome** e **Codice Fiscale** sono obbligatori |
| **Altri Dati** | Nascita, cittadinanza e permesso di soggiorno, titolo di studio, foto, privacy e uso delle immagini, i dati del riquadro **Studente/Destinatario Corsi**, **Codice Sidi** e tutor di riferimento |
| **Genitori/Tutori/Affidatari** | I genitori, con i loro allegati |
| **Progetti/Doti** | La prima iscrizione a un progetto. **Data Iscrizione** e **Data Ritiro** sono già proposte (31/12/9999 se l'allievo non si è ritirato): cambiatele solo se serve |
| **Bisogni Educativi Speciali** | I bisogni educativi certificati |
| **Lingue Conosciute** | Lingue e livello |
| **Esperienze** | Figure professionali ed esperienze lavorative. Con la finestra alle dimensioni di apertura la pagina è tagliata a destra: allargate la finestra |
| **Disponibilità Orari Lavorativi** | Gli orari di lavoro che l'allievo accetta |
| **Conti Correnti** | I conti per le indennità |
| **Allegati Studente** | I documenti personali, con l'anteprima: il documento si aggiunge con **Importa** |
| **Conferma** | Pagina vuota: **Conferma** registra tutto |

Accorgimenti che fanno risparmiare tempo:

- Scrivendo la residenza, il domicilio si compila uguale finché non lo cambiate a mano.
- Un genitore nuovo nasce con il cognome, i telefoni, la mail e la residenza dell'allievo, e con tipo **GENITORE**: correggete quelli che non coincidono. Non riceve invece i dati di nascita dell'allievo (data, sesso, luogo): quelli del genitore si ricavano dal suo codice fiscale.
- La scheda del genitore è impaginata e segna con l'asterisco i campi obbligatori: **Cognome**, **Nome**, **Codice Fiscale** e **Telefono 1**.

![La scheda di un genitore di prova nella procedura](../immagini/Studenti/Studenti-03.png)

- Nell'iscrizione, il referente della pratica è già l'utente che sta compilando.

⚠️ Fino all'ultima pagina nulla è registrato definitivamente: tutto si salva insieme quando concludete la procedura. Se premete **Annulla**, il programma chiede "Annullare l'inserimento dello studente? I dati inseriti non saranno salvati.": rispondendo di sì la procedura si chiude e l'allievo, con tutto ciò che avete compilato, viene scartato; rispondendo di no tornate alla procedura. In nessun caso **Annulla** salva qualcosa.

## Progetti/Corsi

L'elenco mostra le iscrizioni dell'allievo, dalla più recente, con le undici colonne essenziali per riconoscere l'iscrizione. Le altre colonne dei dati dell'iscrizione sono nascoste e si mostrano con **Colonne...** del menu del tasto destro.

### La scheda dell'iscrizione

| Campo | Che cosa c'è da sapere |
|---|---|
| **Progetto** | Obbligatorio. Anno formativo e date del progetto si compilano da soli |
| **Id Corso** | Il corso, quando il progetto ne ha più di uno |
| **Data Iscrizione** | Obbligatoria. Decide da quale lezione l'allievo compare nel registro collettivo |
| **Data Ritiro** | Obbligatoria. Per un allievo che non si è ritirato vale 31/12/9999, che la scheda propone. Una data di ritiro prima della fine del progetto rende l'iscrizione "ritirata" |
| **Numero Registro** | Obbligatorio. Lasciato a 0, al primo salvataggio il programma assegna il numero successivo all'ultimo del progetto |
| **Ore Precedenti Iscrizione** | Obbligatorio: ore già svolte altrove e riconosciute. Zero se non ce ne sono |
| **Id Genitore Firmatario Iscrizione** | Se lo lasciate vuoto, il programma propone il genitore più anziano registrato. Un genitore aggiunto in seguito diventa firmatario delle iscrizioni in corso che non ne hanno uno |
| **Esito Percorso**, **Voto Finale** | Si compilano anche da soli con la valutazione finale (vedete **Valutazioni**) |
| Riquadro **Autorizzazioni** | Le autorizzazioni valide per questa iscrizione (uscite didattiche e anticipate, foto e video, religione cattolica, sportello psicologico, delega SIDI, informativa FSE, patto di corresponsabilità, regolamento) |
| Riquadro **Condizioni Vulnerabilità** | Condizione abitativa, familiare e di vulnerabilità |

Con **Inserisci** la scheda propone **Data Iscrizione** di oggi, **Data Ritiro** 31/12/9999, **Numero Registro** 0 e il genitore firmatario.

![La scheda di una nuova iscrizione](../immagini/Studenti/Studenti-05.png)

Se l'allievo è minorenne e l'iscrizione è in corso, il programma segna il progetto come uno di quelli che richiedono il certificato del casellario giudiziario per il personale, perché chi lavora con minori deve presentarlo.

### Pulsanti di Progetti/Corsi

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Rettifica Data Iscrizione** | Chiede la nuova data (finestra "Data Iscrizione", proposta la data già presente sull'iscrizione) e la scrive sull'iscrizione evidenziata. Se la nuova data è successiva alla data di ritiro, il programma si ferma prima di toccare le presenze, con il messaggio "La data di iscrizione non puo' essere successiva alla data di ritiro.". Le presenze del registro collettivo si adeguano: vedete sotto. | Nessuna | Nell'elenco, con un'iscrizione evidenziata |
| **Registra Ritiro Studente** | Chiede la data del ritiro (finestra "Data Ritiro", proposta la data già presente sull'iscrizione) e la scrive sull'iscrizione evidenziata. Le presenze successive al ritiro vengono tolte. Se la data è precedente a quella d'iscrizione, il programma si ferma prima di toccare le presenze, con il messaggio "La data di ritiro non puo' essere precedente alla data di iscrizione.". | Nessuna | Nell'elenco, con un'iscrizione evidenziata |

Tutti e due i comandi agiscono subito, senza passare dalla scheda e senza una domanda di conferma oltre alla data.

### Che cosa succede alle presenze

Ogni volta che salvate un'iscrizione nuova, o cambiate data d'iscrizione, data di ritiro o progetto, il programma riallinea il registro collettivo dell'allievo:

- per le lezioni del progetto già passate e comprese nel periodo d'iscrizione, crea le presenze mancanti, segnate come **presente**;
- per le lezioni fuori dal periodo, elimina le presenze dell'allievo.

⚠️ Anticipare la data d'iscrizione segna l'allievo presente a tutte le lezioni già svolte fra la nuova data e la vecchia. Se in quei giorni era assente, correggete poi le presenze dal registro.

⚠️ Registrare un ritiro con una data passata cancella le presenze dell'allievo successive a quella data. Non c'è un comando per recuperarle.

Il riallineamento si ferma con un messaggio se tocca giornate con il registro bloccato: il messaggio dice quante giornate e quali, e chiede di sbloccare le presenze dal **Registro Collettivo** (comando **Sblocca Presenze**), ripetere l'operazione e poi bloccarle di nuovo. Le lezioni di un periodo già trasmesso al SIUF vengono saltate quando si tratterebbe di aggiungere presenze; quando si tratterebbe di toglierle, l'operazione si ferma.

⚠️ **Elimina** su un'iscrizione cancella con lei agevolazioni, quote, valutazioni, personalizzazioni, preferenze di tirocinio e accessi a istituzioni. Il programma la rifiuta se l'allievo ha presenze in lezioni svolte nel periodo d'iscrizione o se all'iscrizione è collegato un tirocinio.

### Agevolazioni

Le richieste di agevolazione (borse, riduzioni, esenzioni) per l'iscrizione evidenziata, con richiesta ed esito. È obbligatoria **Agevolazione**.

- Quando registrate un esito senza la data, **Esito Il** prende la data del giorno.
- **Esito** vale "Richiesta in esame", "Accolta", "Respinta" o "Rinuncia"; una richiesta nuova nasce "Richiesta in esame" con la data di oggi. Se l'esito non è "Accolta", **Importo Riconosciuto** torna a zero al salvataggio, anche se l'avete scritto.
- **Quota Dell'Iscrizione** deve essere una delle quote di questa stessa iscrizione.
- **Riduce La Retta** dipende dal tipo di agevolazione e non si cambia qui.

### Rette

Una riga di riepilogo, di sola consultazione (la barra ha solo le frecce e **Aggiorna**): **Pattuito**, **Sconto**, **Dovuto**, **Agevolazioni**, **Rate**, **Rate Scadute**, **Importo Scaduto**, **Prossima Rata**, **Incassato (quote)**, **Residuo**, **Contributi Volontari**, **Materiale Didattico**. **Incassato (quote)** è la somma dei pagamenti di iscrizione (iscrizione, acconto e saldo) registrati in **Pagamenti** per questo allievo e questo progetto, e **Residuo** è il dovuto meno l'incassato. I contributi volontari e il materiale didattico hanno le loro colonne e non riducono il residuo.

### Valutazioni

Voti ed esiti dell'iscrizione: **Tipo Di Valutazione** (obbligatorio), data, annualità, materia, docente, voto e voto massimo (**Su**), con la **Percentuale** calcolata. Il voto non può superare il voto massimo: altrimenti il programma risponde "Il voto non puo' superare il voto massimo.". Una valutazione nuova propone la data di oggi e l'annualità 1.

La valutazione dell'esame finale si registra con **Materia** vuota: in quel caso il voto diventa il **Voto Finale** dell'iscrizione e l'**Esito Di Ammissione** diventa l'**Esito Percorso**: con "Ammesso" l'iscrizione risulta "Diplomato", altrimenti "Non diplomato". **Tipo Di Valutazione** vale "Valutazione intermedia", "Ammissione all'annualità successiva" o "Esame finale"; **Esito Di Ammissione** vale "Ammesso", "Non ammesso" o "Rinuncia".

### Personalizzazioni, Preferenze Di Tirocinio, Accessi A Istituzioni

- **Personalizzazioni**: percorsi personalizzati dell'iscrizione (tipo, descrizione, periodo, ore, azienda, atto). La data d'inizio non può essere dopo quella di fine.
- **Preferenze Di Tirocinio**: per ogni annualità le aziende preferite in ordine di preferenza, con colloquio ed esito. Annualità e ordine non si ripetono. Se scrivete la data del colloquio senza esito, l'esito diventa "In attesa". Il tirocinio abbinato deve essere dello stesso allievo.
- **Accessi A Istituzioni**: richieste di accesso a università o altre istituzioni convenzionate (**Istituzione** obbligatoria), con anno accademico, matricola, crediti riconosciuti, stato e data d'invio della documentazione. Oggetto, percorso e modello di documentazione vengono dalla convenzione.

## Genitori/Tutor/Affidatari

L'elenco mostra i genitori, tutori e affidatari dell'allievo: **Nominativo**, **Codice Fiscale**, **Data Nascita** e poi gli altri dati anagrafici, il tipo (**Tipo Genitore Tutore Aff**) e le spunte delle autorizzazioni (uscita anticipata, tirocini, apprendistato, uscite didattiche, regolamento, religione cattolica, liberatorie). Si aggiungono con **Inserisci** dell'elenco.

![Genitori/Tutor/Affidatari di un allievo di prova, con gli allegati del genitore](../immagini/Studenti/Studenti-06.png)

La scheda, intitolata "Genitore/Tutor/Affidatario", ha in alto foto, uso delle immagini e privacy come quella dell'allievo. Sono obbligatori **Cognome**, **Nome**, **Codice Fiscale** e **Telefono 1**. **Tipo Genitore Tutore Aff** dice se è genitore, tutore o affidatario; per tutori e affidatari compilate gli estremi e la data dell'atto.

Se il genitore è già nell'anagrafe dell'ente (per esempio perché ha un altro figlio iscritto), il programma lo riconosce dal codice fiscale e collega la stessa persona.

⚠️ **Elimina** su un genitore lo scollega dall'allievo; se non ha altri figli registrati, cancella anche la sua scheda di genitore.

Sotto il genitore evidenziato c'è **Allegati**, per i suoi documenti (documento d'identità, atto di tutela).

## Autorizzazioni

Sotto l'allievo non c'è una voce **Autorizzazioni** nell'albero. Le autorizzazioni si registrano nel riquadro **Autorizzazioni** della scheda dell'iscrizione (**Progetti/Corsi**) e, per quelle firmate da un genitore, nella scheda del genitore.

## Bisogni Educativi Speciali, Certificazioni ATS, Scuole Provenienza

- **Bisogni Educativi Speciali**: un bisogno per riga (**Bisogno Educativo Speciale** obbligatorio), con data dell'accertamento ed ente certificatore.
- **Certificazioni ATS**: tipo di certificazione e stato di validità, obbligatori, con ente e data di riferimento.
- **Scuole Provenienza**: una scheda con la scuola di provenienza (codice meccanografico, istituzione, comune, ultima classe), le lingue studiate, la licenza media e l'eventuale abbandono con il suo motivo.

## Attestati Sicurezza

Gli attestati della formazione sulla sicurezza dei lavoratori, dal più recente. Ogni attestato ha **Fonte** e **Stato**.

| Fonte | Come nasce | Che cosa si può fare |
|---|---|---|
| Esterna | Si registra con **Inserisci**: nasce valido e resta legato all'allievo | Si modifica e si elimina |
| Interna | Lo crea il programma dal corso dell'Accordo Stato-Regioni frequentato dall'allievo | Non si modifica né si elimina da qui: si corregge sul partecipante, nella sezione Accordo Stato-Regioni |

La scheda propone **Fonte** "Attestato esterno" e **Stato** "Valido". Per un attestato esterno sono obbligatori **Tipo Modulo**, **Data Conseguimento** ed **Ente Erogatore**; senza **Ente Erogatore** compare "Indicare l'ente erogatore dell'attestato.".

**Data Scadenza Effettiva** è calcolata. Lo stato della copertura che ne risulta è quello del filtro **Stato Copertura** e della colonna dell'elenco **Studenti**.

Sotto l'attestato evidenziato c'è **Allegati**, con l'anteprima, per la copia dell'attestato.

## Tirocini

I tirocini dell'allievo, con progetto, azienda ospitante, tipo, durata, indennità e rimborsi, di sola consultazione: la barra ha solo le frecce e **Aggiorna**. I tirocini si gestiscono nella schermata **Tirocini Stage**, nello stesso gruppo **Studenti** del menu.

Nella scheda del tirocinio sono obbligatori **Desc Tirocinio**, sede operativa, tutor aziendale, **Data Inizio** e **Data Fine**. **Numero Convenzione Regione** e **Protocollo Convenzione Regione** sono dati della convenzione con l'azienda: scrivendoli qui si aggiornano sulla convenzione, e valgono per tutti i tirocini che la usano.

⚠️ Un tirocinio per cui risultano pagate indennità non si elimina.

### Presenze del tirocinio

Accanto all'elenco dei tirocini c'è **Presenze**: ogni riga è una giornata con **Data Lezione**, **Ora Inizio**, **Durata** e **Stato Presenza**, obbligatori; **Ora Fine** è calcolata. Il programma rifiuta una presenza:

- in una data futura, o con durata zero o superiore a 12 ore;
- che si sovrappone a un'altra presenza dello stesso tirocinio;
- fuori dalle date d'inizio e fine del tirocinio, o in un periodo in cui il tirocinio è sospeso o interrotto;
- che si sovrappone, per l'allievo presente, a una presenza in aula, individuale o negli interventi integrativi dello stesso giorno (la sovrapposizione con il sostegno è ammessa).

Le presenze di giornate già trasmesse al SIUF si modificano o si eliminano solo con il permesso **SIUF.ModificaPresenzeTrasmesse**.

Accanto c'è **Allegati**, per i documenti del tirocinio.

## Le presenze dell'allievo

- **Registro Presenze**: tutte le presenze dell'allievo, dalla più recente, senza **Inserisci** né **Elimina** (la barra ha solo **Modifica**): aula, ore individuali, sostegno, tirocinio, interventi integrativi, formazione interna (**Tipo Presenza**), con data, orario, minuti di assenza, tipologia di formazione, materia, docente e **Stato Presenza**. Il numero del progetto è un collegamento alla sua schermata. Le presenze si registrano nei registri, non qui.
- **Assenze (old)** e **Presenze (old)**: le ore di assenza e di presenza registrate con il sistema precedente. **Presenze (old)** è di sola consultazione e ha i totali in fondo; **Assenze (old)** ha ancora **Inserisci**, ma serve solo per i dati del sistema precedente.
- **Riepilogo Sostegno**: per anno formativo, le ore di sostegno svolte e quelle ancora da fare. Contano solo le presenze con **Calcolare** spuntato.

![Il Registro Presenze di un allievo di prova](../immagini/Studenti/Studenti-08.png)

## Profilo lavorativo

- **Lingue Conosciute**: lingua (obbligatoria) e livello.
- **Esperienze/Interessi**: le figure professionali d'interesse, con la disponibilità al lavoro; sotto la figura evidenziata, **Esperienze** elenca le esperienze lavorative (periodo, descrizione obbligatoria, valutazione, se trovata tramite l'ente). **Numero Esperienze Lavorative** si conta da solo.
- **Esiti Occupazionali**: le rilevazioni dopo il diploma (data, mesi dal diploma, fonte, stato occupazionale, coerenza con il percorso, contratto, azienda, ruolo, prosecuzione degli studi).
- **Disp. Orari Contratto**: i tipi di orario di lavoro che l'allievo accetta.

## Conti Correnti

I conti dell'allievo su cui versare le indennità di tirocinio. Scrivete l'**Iban** per intero: sigla del paese, numeri di controllo, CIN, ABI, CAB e numero di conto si separano da soli al salvataggio, e istituto, sportello e comune si ricavano dall'elenco delle banche. La scheda propone **Data Attivazione** di oggi e **Data Chiusura** 31/12/9999. L'IBAN deve avere 27 caratteri, la lunghezza di un IBAN italiano: un conto estero non si registra.

Accanto al conto evidenziato c'è **Indennità**, con **Inserisci** e **Aggiorna**.

![Il conto corrente di un allievo di prova, con il riquadro Indennità a destra](../immagini/Studenti/Studenti-07.png)

## Pagamenti

I pagamenti dell'allievo, dal più recente, di sola consultazione (la barra ha solo le frecce e **Aggiorna**): **Desc Completa Progetto**, **Tipo Pagamento**, **Data Pagamento** e **Note**, senza l'importo. Si registrano nella schermata **Pagamenti**.

## Allegati

I documenti personali dell'allievo. L'elenco non ha **Inserisci**: il documento si aggiunge con **Importa File** dell'anteprima accanto. **Elimina** toglie il documento dall'elenco senza cancellare il file. Se a un allegato assegnate un tipo di documento che prevede una scadenza, la data di scadenza diventa obbligatoria.

## Elenchi/Riepiloghi

- **Elenco Corsi Attivi**: tutte le iscrizioni in corso oggi (progetto iniziato, non finito, allievo non ritirato), in ordine di allievo. La barra mostra anche **Modifica**, **Inserisci** ed **Elimina**: le iscrizioni però si gestiscono da **Progetti/Corsi**. Il numero dell'allievo e quello del progetto sono collegamenti alle loro schermate.
- **Elenco Presenze**: tutte le presenze degli allievi nell'anno formativo scelto con il filtro **Anno Formativo** (all'apertura l'anno in corso), di sola consultazione. Si apre vuoto: scegliete l'anno e premete **Aggiorna** per leggere le presenze. Le colonne hanno titoli in italiano. Serve soprattutto per esportarle.

## Import

Queste voci conservano i file con gli elenchi di allievi ricevuti dall'esterno e le righe che ne sono state lette.

- **Sidi** e **Spaggiari**: i file importati dal SIDI e dal registro elettronico Spaggiari, con nome, data di ricezione e di elaborazione; sotto il file evidenziato, **Righe** mostra le righe lette e l'allievo che ne è nato. Sopra **Sidi** non c'è un comando per importare un file nuovo: la barra ha **Modifica** ed **Elimina**.
- **Domande Iscrizione**: i file delle domande d'iscrizione online. Sotto il file evidenziato, **Domande** mostra le domande lette, con il filtro **Iscrizione** per vedere solo quelle già trasformate in iscrizione o solo le altre.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Importa** | Chiede il file delle domande (formato CSV) e lo elabora subito: per ogni domanda cerca l'allievo per codice fiscale e lo crea se manca, trova il progetto dall'indirizzo formativo e iscrive l'allievo dal 1° settembre dell'anno in corso. Alla fine l'elenco mostra il file appena importato. Un file già importato viene rifiutato. | Nessuna | Sopra **Domande Iscrizione** |
| **Elabora** | Dopo la domanda "Si desidera elaborare il file selezionato?" rielabora il file evidenziato: completa le domande rimaste senza allievo, senza progetto o senza iscrizione. | Nessuna | Sopra **Domande Iscrizione**, con un file evidenziato |

⚠️ **Importa** ed **Elabora** creano in una volta sola anagrafiche, allievi e iscrizioni per tutte le righe del file, con le presenze che ne seguono. Controllate il file prima di importarlo: non c'è un comando per annullare l'importazione.

L'abbinamento fra indirizzo formativo e progetto sta in una tabella dell'anno formativo: un indirizzo nuovo vi viene aggiunto senza progetto, e le sue domande restano senza iscrizione finché non indicate il progetto e premete **Elabora**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Codice fiscale non valido: sono ammessi 16 caratteri fra lettere e cifre oppure 11 cifre. Se il dato arriva da un file importato, controllare l'ordine delle colonne." | Il codice fiscale dell'allievo o del genitore non ha la forma giusta | Correggetelo |
| "Codice fiscale non valido:" seguito dal codice, mentre scrivete | Il carattere di controllo non torna | Ricontrollate il codice |
| "La data di ritiro non puo' essere precedente alla data di iscrizione." | Con **Registra Ritiro Studente** avete scritto una data prima dell'iscrizione. Le presenze non sono state toccate | Scrivete una data dal giorno d'iscrizione in poi |
| "La data di iscrizione non puo' essere successiva alla data di ritiro." | Con **Rettifica Data Iscrizione** avete scritto una data dopo il ritiro. Le presenze non sono state toccate | Scrivete una data fino al giorno del ritiro |
| "Il voto non puo' superare il voto massimo." | In **Valutazioni** il voto supera **Su** | Correggete voto o voto massimo |
| "Data autorizzazione uso immagine richiesta." | **Aut. Uso Immagine** è spuntata senza **Aut. Dal Giorno** | Compilate la data |
| "Autorizzazione Risorse.Privacy necessaria per questa operazione." e l'analogo per **Risorse.Responsabile** | Avete cambiato privacy o uso delle immagini di un allievo già registrato senza il permesso | Rivolgetevi a chi ha il permesso |
| "Questa persona risulta gia' iscritta al progetto con un'altra scheda anagrafica: probabile scheda doppia. ..." | La stessa persona ha due schede e l'altra è già iscritta al progetto | Usate la scheda già iscritta, o fate unire le due schede |
| "Lo studente ha gia' un progetto di sostegno trasversale attivo in questo periodo: ..." | Un allievo sta su un solo progetto di sostegno trasversale alla volta | Chiudete prima l'altra iscrizione |
| "Con iscrizione dal ... mancano presenze dell'allievo in ... giornate con il registro bloccato ..." | Il riallineamento delle presenze tocca giornate bloccate | Sbloccate le presenze dal **Registro Collettivo**, ripetete, poi bloccatele |
| "Con iscrizione dal ... restano fuori dal periodo presenze dell'allievo in ... giornate con il registro bloccato ..." | Come sopra, quando le presenze andrebbero tolte | Come sopra |
| "Esistono rilevamenti per questo studente e progetto: impossibile eliminare." seguito dai numeri di allievo e progetto | L'allievo ha presenze in lezioni svolte nel periodo d'iscrizione | Non eliminate l'iscrizione: registrate il ritiro |
| "A questa iscrizione e' collegato un tirocinio: impossibile eliminarla. ..." | L'iscrizione ha un tirocinio | Eliminate il tirocinio o collegatelo a un'altra iscrizione |
| "La quota indicata non appartiene all'iscrizione dello studente." | In **Agevolazioni** avete scelto una quota di un'altra iscrizione | Scegliete una quota di questa iscrizione |
| "Il tirocinio indicato non appartiene allo studente." | In **Preferenze Di Tirocinio** il tirocinio abbinato è di un altro allievo | Correggete l'abbinamento |
| "Indicare l'ente erogatore dell'attestato." | Manca **Ente Erogatore** | Compilatelo |
| "Attestato generato dal corso della sezione Accordo Stato-Regioni: non e' modificabile a mano." (o "eliminabile") | L'attestato è interno | Correggete il partecipante nella sezione Accordo Stato-Regioni |
| "Presenze tirocinio: sovrapposizione ora inizio/fine." | Due presenze dello stesso tirocinio si accavallano | Correggete l'orario |
| "Data lezione non compatibile con il periodo di tirocinio." | La data è fuori dal tirocinio | Controllate la data o le date del tirocinio |
| "Il tirocinio risulta sospeso alla data indicata." (o "interrotto") | In quella data il tirocinio era fermo | Controllate la data |
| "Esistono rilevamenti ... per lo studente ...." | L'allievo era presente altrove alla stessa ora | Correggete l'una o l'altra presenza |
| "Risultano pagamenti indennità effettuati per questo tirocinio," | State eliminando un tirocinio con indennità pagate | Non eliminatelo |
| "Lunghezza codice IBAN non valida: " seguito dal numero di caratteri | L'IBAN non ha 27 caratteri | Ricontrollatelo |
| "Utente già generato per lo studente selezionato." / "Utente di sistema già generato per l'anagrafica selezionata." | L'allievo ha già un utente di Gesty | Nessuna azione |
| "Nessuno studente selezionato." | Fra gli allievi selezionati nessuno è senza utente | Selezionate gli allievi giusti |
| "File già importato: " seguito da un numero | Lo stesso file di domande è già stato importato | Cercatelo in **Domande Iscrizione** con quel numero |
| "Indicare la data di scadenza del documento (...)." | Il tipo di allegato scelto prevede una scadenza | Compilate la data di scadenza |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per gli allievi, nella cartella **Studenti**; se la cartella è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Tutte le voci e tutti i comandi della schermata sono visibili a tutti; i permessi agiscono al salvataggio.

| Permesso (nome nella gestione utenti) | Che cosa consente qui |
|---|---|
| **Risorse.Privacy** | Cambiare il consenso alla privacy, e le sue date, di un allievo già registrato |
| **Risorse.Responsabile** | Cambiare l'autorizzazione all'uso delle immagini, e le sue date, di un allievo già registrato |
| **SIUF.ModificaPresenzeTrasmesse** | Modificare o eliminare presenze di tirocinio di giornate già trasmesse al SIUF |

Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Anagrafiche**, per l'anagrafe unica dell'ente.
- **Pagamenti**, per registrare i pagamenti degli allievi.
- **Registro Studenti**, per le presenze.
- **Tirocini Stage**, per creare i tirocini.
