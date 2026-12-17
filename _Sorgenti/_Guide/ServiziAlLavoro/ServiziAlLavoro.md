# Servizi Al Lavoro

In **Servizi Al Lavoro** si tiene l'anagrafica delle persone che si rivolgono allo sportello di orientamento al lavoro e, per ciascuna, i servizi ricevuti, i colloqui, le candidature alle richieste delle aziende, le note e i documenti; in più si registrano gli accessi delle aziende allo sportello e si tengono le tabelle del servizio (sportelli, servizi, operatori, comuni). La usano gli operatori dello sportello. Le schede contengono dati personali e, nella situazione occupazionale, anche informazioni sulla condizione della persona (categoria protetta, servizi sociali): apritele solo per il lavoro che dovete fare.

## Dove si trova

Scheda **Servizi alla Persona** del menu principale, gruppo **Servizi Al Lavoro**, pulsante **Servizi Al Lavoro**.

Dall'anagrafica di un utente che è anche allievo, il collegamento **Id Studente** porta alla scheda dell'allievo.

## Come si lavora

1. Aprite **Servizi Al Lavoro**: la voce **Utenti SAL** mostra le persone dello sportello in ordine alfabetico.
2. Per una persona nuova premete **Inserisci** e compilate la scheda: cognome, nome, codice fiscale (obbligatori), sportello, data del primo accesso, contatti e situazione occupazionale. Confermate con **Ok**.
3. Con la persona evidenziata, scegliete la voce **Servizi** e premete **Aggiungi Servizi**: selezionate i servizi erogati e confermate. Ognuno viene registrato con la data di oggi.
4. Per un colloquio, scegliete **Schede Colloquio** e premete **Inserisci**; per una nota libera, **Note**; per i documenti, **Allegati**.
5. Quando un'azienda si presenta allo sportello, aprite **Accessi Aziende**, premete **Inserisci** e scrivete data, azienda e motivo dell'accesso. Se l'azienda non è ancora in archivio, premete **Nuova Azienda**.
6. A fine periodo consultate **Elenco Servizi Utenti** per vedere tutti i servizi erogati, con anno e semestre.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci, in quattro gruppi (il primo non ha nome).

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| (nessuno) | **Utenti SAL** | Le persone dello sportello. Sotto l'elenco compaiono, a scelta, **Servizi**, **Schede Colloquio**, **Candidature**, **Note** e **Allegati** della persona evidenziata |
| **Aziende** | **Accessi Aziende** | Gli accessi delle aziende allo sportello |
| **Riepilogo** | **Elenco Servizi Utenti** | Tutti i servizi erogati, di tutte le persone, in sola consultazione |
| **Tabelle** | **Comuni**, **Servizi**, **Sportelli**, **Operatori** | I valori fra cui scegliere nelle schede |

**Servizi**, **Schede Colloquio**, **Candidature**, **Note** e **Allegati** non sono voci autonome: cambiano con la riga evidenziata in **Utenti SAL**.

Sopra **Accessi Aziende** ci sono due filtri, **Anno** (all'apertura mostra "Tutti", cioè tutti gli anni) e **Sportello** (all'apertura "Tutti", cioè tutti gli sportelli), e il pulsante **Nuova Azienda**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Utenti SAL

L'elenco mostra: **Id Utente Sal**, **Sportello Sal**, le caselle **Disponibile Testimonial** e **Disponibile Peer Educator**, **Id Studente** (se la persona è anche un allievo), titolo, cognome, nome, codice fiscale, **Numero Accessi**, **Data Primo Accesso**, **Data Ultimo Accesso** e le note; ci sono altre colonne a destra.

### La scheda dell'utente

La scheda, intitolata "Utente SAL", è divisa in riquadri: **Aut. Uso Immagine**, **Inf. Privacy**, **ID**, **Altro** (con **Id Studente**), **Nominativo**, **Servizi SAL**, **Contatti**, e più sotto residenza, domicilio e situazione occupazionale. Sono obbligatori **Cognome**, **Nome** e **Codice Fiscale**; le caselle della situazione occupazionale hanno sempre un valore, e **Stato Occupazionale** e **Disponibilita Orario** vanno scelti.

- Dal **Codice Fiscale** il programma ricava da solo sesso e data di nascita, se li lasciate vuoti. **Eta** e **Maggiorenne** sono calcolati.
- **Id Utente Sal**, **Numero Accessi**, **Data Ultimo Accesso**, l'elenco dei servizi e **Cittadinanza** sono in sola lettura. **Numero Accessi** conta i giorni diversi in cui è stato registrato un servizio (due servizi nello stesso giorno danno 1), e **Data Ultimo Accesso** è la data del servizio più recente; **Elenco Servizi** riporta i nomi dei servizi separati da virgola. **Data Primo Accesso** invece si scrive a mano e non dipende dai servizi.
- ⚠️ La persona è registrata nell'anagrafica unica dell'ente. Se salvate un utente nuovo che il programma riconosce come una persona già presente (stesso codice fiscale o stessa partita IVA, oppure stessi cognome, nome e comune di residenza), compare un avviso con il nome e l'identificativo della persona trovata e la domanda "Procedere con il salvataggio?". Rispondendo **No** il salvataggio si annulla e la scheda resta aperta; rispondendo **Sì** il programma non crea un duplicato ma aggiorna l'anagrafica esistente con i dati che avete scritto, campi vuoti compresi: controllateli prima di confermare. L'avviso riguarda la scheda **Utente SAL** di Servizi Al Lavoro. Il programma controlla il codice fiscale appena lo scrivete e, se non è valido, risponde "Codice fiscale non valido: ..." e non ricava sesso e data di nascita.
- **Autorizzazione Uso Immagine** richiede la data di inizio ("Data autorizzazione uso immagine richiesta."). Per cambiare lo stato della privacy firmata e le sue date, o dell'autorizzazione all'uso dell'immagine, serve un permesso (vedete "Voci e comandi riservati").
- **Disponibile Testimonial** e **Disponibile Peer Educator** indicano la disponibilità della persona a raccontare la propria esperienza o ad affiancare altri; quando ne accendete una, il programma scrive da solo la data di adesione alla rete.
- Le figure professionali, le lingue straniere e le patenti si scelgono dalle caselle a elenco multiplo: sono quelle che usa **Inserimento Lavorativo** per cercare chi risponde a una richiesta.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Inserisci**, **Modifica**, **Elimina** | Come negli altri elenchi. **Elimina** chiede "Elimino il record?". Eliminando un utente si elimina la sua scheda del servizio; se l'utente è anche allievo, l'anagrafica e l'allievo restano | Nessuna | Nell'elenco |

## Servizi

L'elenco, sotto la persona evidenziata, mostra i servizi che le sono stati erogati dal più recente: **Data Servizio**, **Servizio Sal**, descrizione, note, sportello e operatore.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Aggiungi Servizi** | Apre la finestra "Servizi" con i servizi che la persona **non ha ancora ricevuto**. Selezionate uno o più servizi con le caselle di spunta (o con **Tutti** e **Nessuno**) e premete **Ok**: per ognuno nasce una riga con la data di oggi. Se la tabella **Servizi** è vuota, o la persona li ha già ricevuti tutti, la finestra è vuota ("nessun dato da visualizzare"). | Nessuna | Nell'elenco dei servizi |
| **Inserisci** | Apre la scheda per registrare un servizio a mano, con data a scelta (utile per un servizio già erogato in passato o per ripetere lo stesso servizio). | Nessuna | Nell'elenco dei servizi |

La scheda del servizio ha: **Data Servizio**, **Sportello Sal**, **Id Operatore Sal** (l'operatore che l'ha erogato), **Servizio Sal** (obbligatorio), **Desc Servizio** e **Note Servizio**. **Anno Solare**, **Semestre** e **Primo Accesso** sono calcolati dalla data: il semestre è 1 fino a giugno e 2 da luglio; "Primo Accesso" è acceso sul servizio più vecchio della persona.

**Aggiungi Servizi** non propone i servizi già ricevuti, per non registrare due volte lo stesso servizio per sbaglio. Se un servizio va ripetuto, usate **Inserisci**.

## Schede Colloquio

Una riga per colloquio: **Data Colloquio**, **Esito Colloquio**, nove valutazioni (**Aspetto Esteriore**, **Comunicazione**, **Comprensione**, **Linguaggio**, **Flessibilita**, **Emotivita**, **Immagine**, **Aspirazioni**, **Motivazione**) e **Note**. Non c'è **Elimina**: un colloquio registrato non si cancella da qui. **Data Colloquio** è obbligatoria e propone la data di oggi.

## Candidature

Le candidature della persona alle richieste delle aziende: richiesta, azienda, figura professionale, sede, data della richiesta, **Data Candidatura**, **Accettato**. L'elenco è di sola consultazione: non ha **Inserisci** né **Elimina**; le candidature si creano da **Inserimento Lavorativo**. Nella barra ci sono solo **Modifica** e **Aggiorna**. Nella scheda si scrivono **Data Candidatura**, **Stato Proposta** e le note; sopra compaiono, in sola lettura, la richiesta, l'azienda e la figura professionale. La casella **Accettato** non è nella scheda, perché dipende dallo stato della proposta: l'esito della candidatura si imposta con **Stato Proposta** (Non candidabile, Candidabile, Attesa risposta, Proposta accettata, Proposta rifiutata), e **Accettato** nell'elenco, in sola lettura, si accende da solo con "Proposta accettata".
## Note

Annotazioni libere sulla persona, con data: **Data Nota** (obbligatoria) e **Note Utente**.

## Allegati

I documenti della persona: numero, data, anno formativo, tipo, nome del file e descrizione. Per aggiungere un documento usate **Importa File** nel riquadro di anteprima a destra: la barra dell'elenco non ha **Inserisci**. Se scegliete un tipo di documento con scadenza obbligatoria dovete scrivere la data (vedete "Se il programma rifiuta"). I documenti eliminati restano nell'archivio ma non compaiono più nell'elenco.

## Accessi Aziende

Ogni riga è un accesso di un'azienda allo sportello: **Id Accesso Azienda**, **Azienda**, **Sportello Sal**, **Id Operatore Sal**, **Nominativo Operatore Sal**, **Data Accesso**, **Anno Solare**, **Semestre**, **Primo Accesso**, **Descrizione Accesso**, **Note Accesso**.

La scheda richiede **Data Accesso**, **Id Azienda** (da elenco, con collegamento alla scheda dell'azienda) e **Descrizione Accesso**. Come per gli utenti, **Anno Solare**, **Semestre** e **Primo Accesso** sono calcolati.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuova Azienda** | Apre la procedura guidata "Inserimento Azienda Ospitante" (vedete sotto). Al termine non collega da sola l'azienda a un accesso: poi sceglietela dall'elenco in un nuovo accesso. | Nessuna | Nella barra di **Accessi Aziende** |

### La procedura "Inserimento Azienda Ospitante"

La finestra si intitola "Nuova Azienda Ospitante". Procedura guidata a più pagine, nell'ordine: **Cerca** (codice fiscale e partita IVA, con subito sotto i dati dell'azienda: **Ragione Sociale** obbligatoria; se lasciate vuota **Azienda** il programma la riempie con la ragione sociale), **Dettaglio Azienda**, **Contatti/Tutor Aziendali**, **Convenzioni**, **Sedi Operative** (con **Ambiti Inserimento** e **Mansioni**) e **Conferma**. I pulsanti sono **Indietro**, **Continua** (alla fine **Conferma**), **Annulla** e **Guida**.

![La procedura Inserimento Azienda Ospitante](../immagini/ServiziAlLavoro/ServiziAlLavoro-g17_1.png?larghezza=423)

1. Scrivete il codice fiscale o la partita IVA e premete **Cerca** (la casella **Estero** accetta numeri non italiani, senza il controllo previsto per quelli italiani). Se l'azienda esiste già, il programma chiede "L'azienda è già presente: aprirla?": con **Sì** la apre con i suoi dati, con **No** potete cercare un altro codice. Se non esiste, chiede "Nessuna azienda trovata per il codice fiscale/p.iva indicati. Si desidera inserire una nuova azienda?": rispondendo **Sì** si apre la scheda con i codici già scritti. Non si possono avere due aziende con lo stesso codice fiscale o la stessa partita IVA: **Continua** e **Conferma** rifiutano il doppione. ⚠️ Con un'azienda già presente, ciò che cambiate nelle pagine seguenti modifica quell'azienda, e **Conferma** lo salva.
2. Compilate le pagine successive. Se mancano contatti o convenzioni il programma lo segnala ("Nessun contatto o tutor aziendale inserito.", "Nessuna convenzione inserita.") ma vi lascia proseguire con **OK**. Per ogni contatto hanno l'asterisco **Cognome**, **Nome**, **Codice Fiscale** e **Telefono 1**: senza **Codice Fiscale** o **Telefono 1** il pulsante **Ok** resta spento. Con la casella **Legale Rappresentante** indicate chi rappresenta l'azienda: nella convenzione lo trovate già compilato come delegato alla firma, con la qualifica "Titolare" (finché il delegato è lui, se la svuotate torna "Titolare"). Il delegato si può scegliere anche fra gli altri contatti, compresi quelli appena inseriti: in quel caso controllate la qualifica.
3. Nella pagina delle sedi premete **Inserisci** (il **+**) e scrivete almeno il nome di una **sede operativa**. Senza sede, passando oltre con **Continua** compare l'avviso "Nessuna sede operativa inserita: per concludere la procedura serve almeno una sede." (che non vi blocca), e **Conferma** risponde "Nessuna sede operativa inserita." e non va a buon fine: l'azienda non viene salvata.
4. Il riepilogo finale mostra l'**Id Azienda**, la ragione sociale, il codice fiscale e la partita IVA. Con **Conferma** il programma salva tutto insieme e chiude la finestra. Con **Annulla**, in qualunque pagina, il programma chiede "Annullare l'inserimento? I dati inseriti non saranno salvati.": con **Sì** la finestra si chiude senza salvare nulla, con **No** restate dove eravate.

Le aziende nuove nascono con le caselle "beneficiaria di servizi" e "fornitrice di servizi" accese.

Nella scheda di un accesso, in alto, c'è lo stesso pulsante **Nuova Azienda**. Dopo la creazione l'azienda non è collegata da sola all'accesso: sceglietela dall'elenco **Id Azienda**.

## Elenco Servizi Utenti

Elenco di sola consultazione di tutti i servizi erogati: numero, persona (nominativo, codice fiscale, data di nascita, comune di residenza), data, anno, semestre, primo accesso, servizio, descrizione e note. Non ha filtri sulla barra; per cercare usate il filtro delle colonne (vedete "Comandi comuni degli elenchi"). È il punto di partenza per le statistiche semestrali dello sportello.

## Le tabelle

- **Comuni**: i comuni serviti (**Belfiore**, **Comune**) con la casella **Consorziato**, che dice se il comune fa parte del consorzio.
- **Servizi**: i nomi dei servizi che si possono erogare. Una sola colonna, **Servizio Sal**. Finché la tabella è vuota **Aggiungi Servizi** non propone nulla.
- **Sportelli**: i nomi degli sportelli. Una sola colonna, **Sportello Sal**.
- **Operatori**: le persone che erogano i servizi, scelte fra le anagrafiche, con il loro indirizzo di posta dell'ente.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Data autorizzazione uso immagine richiesta." | Avete acceso **Autorizzazione Uso Immagine** senza la data di inizio. | Scrivete **Autorizzazione Imm Dal Giorno**. |
| "Indicare la data di scadenza del documento (...)." | Nella scheda di un allegato avete scelto un tipo che ha una scadenza obbligatoria. | Scrivete la data di scadenza del documento. |
| "Codice fiscale o partita IVA non specificati." | Nella procedura "Inserimento Azienda Ospitante" avete premuto **Cerca** o **Continua** senza i due codici. | Scrivete almeno uno dei due. |
| "Partita IVA non valida: ..." | Avete premuto **Cerca** con una partita IVA con la cifra di controllo sbagliata. | Controllate le cifre. |
| "Sal Utenti: i campi seguenti devono avere un valore: Stato Occupazionale, Disponibilita Orario" | Nella scheda di un utente nuovo mancano questi due campi. | Sceglieteli dall'elenco. |
| "AziendeElencoAccessi: i campi seguenti devono avere un valore: Id Azienda, Descrizione Accesso" | Nella scheda di un accesso mancano l'azienda e la descrizione. | Compilateli. |
| "Codice fiscale/Partita Iva non validi." | Il codice scritto non è valido. | Correggetelo. |
| "Codice fiscale/partita iva già presenti in aziende." | Un'altra azienda ha già lo stesso codice. | Cercate l'azienda con **Cerca** invece di crearla di nuovo. |
| "Partita IVA già presente in aziende." / "Codice fiscale già presente in aziende." | Lo stesso doppione, segnalato alla conferma o per un'azienda estera. | Cercate l'azienda con **Cerca** e usate quella esistente. |
| "L'azienda è già presente: aprirla?" | Domanda, non errore: **Cerca** ha trovato l'azienda. | **Sì** per aprirla, **No** per cercare altro. |
| "Annullare l'inserimento? I dati inseriti non saranno salvati." | Domanda, non errore: avete premuto **Annulla** nella procedura. | **Sì** per chiudere senza salvare, **No** per restare. |
| "Codice fiscale non valido: ..." / "Partita IVA non valida: ..." | Avete premuto **Cerca** con un codice sbagliato. | Controllate le cifre; per un'azienda estera accendete **Estero**. |
| "Nessuna sede operativa inserita." / "Nessuna sede operativa inserita: per concludere la procedura serve almeno una sede." | Avete proseguito o chiuso la procedura senza sedi (il secondo testo è un avviso che non blocca, il primo ferma la conferma). | Aggiungete almeno una sede. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per i **Servizi Al Lavoro**: se la cartella è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Per modificare nella scheda dell'utente lo stato della **Informativa Privacy Firmata** o le sue date serve il permesso **Risorse.Privacy**; per l'**Autorizzazione Uso Immagine** serve **Risorse.Responsabile**. Senza il permesso il programma rifiuta il salvataggio con il messaggio sull'autorizzazione necessaria (testo predefinito: "Autorizzazione necessaria per questa operazione."). Il controllo scatta solo se cambia lo stato della firma, o le sue date mentre la firma è presente (e analogamente per l'uso dell'immagine). Il permesso **Aziende.Inserimento** esiste nell'elenco dei permessi, ma nessuna procedura né pulsante lo controlla: la procedura "Inserimento Azienda Ospitante" non è quindi bloccata a chi non lo ha. Un amministratore può inoltre nascondere voci e pulsanti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Inserimento Lavorativo**, dove si gestiscono le richieste di personale delle aziende e si propongono i candidati.
- **Aziende**, per la scheda completa dell'azienda.
