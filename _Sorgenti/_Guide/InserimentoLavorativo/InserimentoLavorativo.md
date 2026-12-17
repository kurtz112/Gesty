# Inserimento Lavorativo

In **Inserimento Lavorativo** si gestiscono le richieste di personale che le aziende fanno all'ente: per ogni richiesta si cerca fra le persone note all'ente chi ha le caratteristiche richieste, si pianificano i colloqui e si propongono i candidati all'azienda. La usa di solito chi segue l'inserimento al lavoro; le persone che compaiono qui sono dati personali: apritela solo per il lavoro che dovete fare.

## Dove si trova

Scheda **Servizi alla Persona** del menu principale, gruppo **Servizi Al Lavoro**, pulsante **Inserimento Lavorativo**.

Nessun'altra schermata la apre con un clic.

## Come si lavora

1. Aprite **Inserimento Lavorativo**: la voce **Richieste Personale** mostra, in un'unica pagina, l'elenco delle richieste in alto, gli **Allegati** a destra e, sotto, l'elenco **Profili** della richiesta evidenziata con le schede **Colloqui**, **Corsi Sostenuti/Tirocini**, **Storico Colloqui** e **Storico Candidature**; a destra dell'elenco **Profili** stanno **Candidature** e **Allegati**. Il filtro **Stato** è su "Tutti".
2. Premete **Nuova Richiesta** e compilate la scheda: azienda e testo della richiesta sono gli unici campi obbligatori; i requisiti (figura professionale, sesso, età, titolo di studio, patente, sede e distanza massima) restringono la ricerca. Confermate con **Ok**.
3. Con la richiesta evidenziata, nella barra dell'elenco **Profili** premete **Ricerca Profili**: il programma elenca le persone che rispondono ai requisiti. Spuntate quelle che vi interessano (la casella dell'intestazione le spunta tutte) e premete **Ok**.
4. Per ogni persona scelta (una riga dell'elenco **Profili**), premete **Pianifica Colloquio** e compilate la scheda del colloquio.
5. Se la persona è adatta, premete **Proponi Candidato**: compare la scheda della candidatura, in cui dovete scrivere anche la **Data Colloquio** e, se serve, cambiare lo **Stato Proposta**. Sulla persona restano visibili anche i colloqui e le candidature passate.
6. Quando l'azienda risponde, riaprite la richiesta e portate il suo **Stato Richiesta** su "Chiusa" (o "Annullata"); la **Data Chiusura**, se la volete, la scrivete voi.

![Dalla richiesta dell'azienda alla chiusura](../immagini/InserimentoLavorativo/InserimentoLavorativo-d1.png?larghezza=340)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci.

| Voce | Che cosa contiene |
|---|---|
| **Richieste Personale** | Le richieste delle aziende, e nella stessa pagina l'elenco **Profili** delle persone individuate per la richiesta evidenziata. Sotto il **Profili** ci sono le schede **Colloqui**, **Corsi Sostenuti/Tirocini**, **Storico Colloqui** e **Storico Candidature**; a destra le schede **Candidature** e **Allegati** (e in alto a destra gli **Allegati** della richiesta) |
| **Curricula Esterni** | Si apre, ma mostra solo un elenco vuoto ("nessun dato da visualizzare") con la barra delle frecce: non ha pulsanti per inserire e non c'è una tabella da cui leggere. La voce non è utilizzabile |
| **Figure Professionali** | Le figure professionali, con la loro area. Sotto: **Utenti** (le persone che hanno dichiarato quella figura fra le proprie disponibilità) e **Studenti** (gli allievi iscritti a corsi che preparano quella figura) |
| **Transcodifica GIS** | I progetti ancora senza codice GIS |

Gli elenchi e le schede della pagina **Richieste Personale** mostrano i dati collegati alla riga evidenziata nell'elenco soprastante.

Sopra l'elenco **Richieste Personale** c'è il filtro **Stato**, con i valori **Tutti**, "APERTA", "CHIUSA" e "ANNULLATA"; all'apertura è su **Tutti**. La richiesta chiusa compare scegliendo "CHIUSA" e sparisce scegliendo "APERTA".

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Richieste Personale

**Nuova Richiesta** prende il posto di **Inserisci**. L'elenco mostra, per ogni richiesta, l'azienda, il referente, le date, lo stato, i requisiti e quattro contatori: **Numero Profili Individuati** (le persone scelte), **Numero Colloqui Effettuati** e **Numero Candidature** (entrambi contano le persone con una candidatura registrata, quindi coincidono), **Numero Proposte** (le candidature non segnate come "non candidabile") e **Numero Assunzioni** (le candidature accettate).

### La scheda della richiesta

La scheda si intitola "Richieste_ Personale". Gli unici campi con l'asterisco rosso sono **Id Azienda** e **Richiesta**: gli altri (**Data Richiesta**, **Stato Richiesta**, **Orario**, **Sesso**, **Eta Minima**, **Eta Massima**, **Distanza Max**) partono già valorizzati (oggi, Aperta, Indefinito, Indifferente, 0, 0, 0) e le caselle **Esperienza**, **Automunito** e **Uso Pc** partono spente.

- **Stato Richiesta** vale "Aperta" alla creazione; poi "Chiusa" o "Annullata". Il programma accetta la chiusura senza **Data Chiusura** e non la scrive da solo: la inserite voi.
- **Sesso** ha tre valori: maschile, femminile, indifferente. Con "indifferente" la ricerca non guarda il sesso.
- **Eta Massima** a 0 vuol dire nessun limite. Un'età massima inferiore alla minima viene rifiutata dal database (vedete "Se il programma rifiuta").
- **Sede Lavorativa**, **Cap** e **Distanza Max** vanno insieme: se indicate una sede, la ricerca considera solo le persone che abitano entro la distanza massima dal suo CAP; se la sede è vuota la distanza non conta. Con la sede e **Distanza Max** a 0 restano le sole persone dello stesso CAP.
- **Orario** (unico, spezzato, indefinito) si registra ma la ricerca dei profili non lo usa.
- **Figura Professionale**, **Titolo Di Studio** e **Patente** restringono la ricerca solo se compilati.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuova Richiesta** | Apre la scheda per una richiesta nuova. | Nessuna | Nell'elenco |
| **Ricerca Profili** | Esegue la ricerca sulla richiesta evidenziata (vedete sotto). | Nessuna | Nella barra dell'elenco **Profili** e nella scheda del profilo. Nella barra dell'elenco delle richieste e nel menu del tasto destro non compare |

**Allegati.** I documenti della richiesta (per esempio l'offerta dell'azienda): numero, data di inserimento, anno formativo, tipo e descrizione. Il comando per aggiungere un file non è nella barra dell'elenco ma nel riquadro di anteprima a destra (**Importa File**). Se scegliete un tipo di documento che ha una scadenza obbligatoria, il programma vi chiede di scrivere la data (vedete "Se il programma rifiuta").

## Profili

L'elenco **Profili** mostra le persone scelte per la richiesta evidenziata: nominativo, codice fiscale, contatti, residenza, titolo di studio e tre indicatori (**Colloquio**, **Proposta**, **Candidatura**) che dicono se la persona ha già un colloquio, una proposta o una candidatura accettata per questa richiesta. Non c'è **Inserisci**: le persone si aggiungono solo con **Ricerca Profili**. Nella barra, oltre a **Ricerca Profili**, **Pianifica Colloquio** e **Proponi Candidato**, ci sono **Modifica** ed **Elimina** (matita e cestino) quando l'elenco ha righe.

La scheda **Profilo** mostra la foto, i dati anagrafici (id, cognome, nome, codice fiscale, sesso, nascita, luogo e stato di nascita, cittadinanza, permesso di soggiorno), residenza, domicilio, telefoni, posta e il titolo di studio. È tutta in sola lettura. Non compaiono dati sanitari (patologie, allergie, intolleranze, assistenza educativa) né note: sono dati personali, quindi aprite la scheda solo per il lavoro che dovete fare.

Se l'aggiunta di una persona fallisce (per esempio perché è già presente) compare il messaggio di errore e il programma annulla da solo la riga rimasta in inserimento e rilegge l'elenco **Profili**. Se dopo un errore vedete ancora una riga in inserimento con la barra Applica/Annulla attiva, premete Annulla (✗), altrimenti ogni modifica della richiesta ripropone lo stesso errore.

### La ricerca dei profili

**Ricerca Profili** apre la finestra "Risultati" con le persone che soddisfano la richiesta: **Nominativo**, **Comune**, **Distanza**, **Corsi Frequentati**, **Data Ultimo Colloquio** e i numeri di anagrafica. Si selezionano le righe con le caselle di spunta (quella dell'intestazione le spunta tutte); la finestra ha solo **Ok**, che aggiunge ai profili le righe spuntate, e **Annulla**, che non aggiunge nulla.

Il programma cerca in due gruppi:

- gli **allievi** iscritti ad almeno un corso, che hanno frequentato un progetto per la figura richiesta oppure hanno dichiarato la loro disponibilità per quella figura;
- gli **utenti** dei servizi al lavoro che hanno dichiarato la disponibilità per quella figura.

Per entrambi valgono gli altri requisiti della richiesta: età, sesso, titolo di studio, patente, automunito, uso del computer, esperienza nella figura e distanza. Chi non ha un CAP di residenza o di domicilio, o non ha la data di nascita, non compare.

Una persona che è insieme allievo e utente può comparire due volte. La **Data Ultimo Colloquio** dei due gruppi non è calcolata allo stesso modo: per gli allievi è l'ultimo colloquio registrato nelle schede colloquio, per gli utenti è la data dell'ultima candidatura.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Ricerca Profili** | Come sopra. | Nessuna | Nell'elenco dei profili |
| **Pianifica Colloquio** | Apre la scheda **Colloqui** su un colloquio nuovo per la persona evidenziata. | Nessuna | Nell'elenco dei profili |
| **Proponi Candidato** | Apre la scheda **Candidature** su una candidatura nuova per la persona evidenziata. | Nessuna | Nell'elenco dei profili |

### Colloqui

Sotto la persona evidenziata, l'elenco mostra le schede colloquio: numero, **Data Colloquio**, **Esito Colloquio** e **Note**. Sono le stesse schede che si vedono in **Servizi Al Lavoro**, voce **Schede Colloquio**: il colloquio appartiene alla persona, non alla richiesta.

La scheda contiene l'**Id Scheda Colloquio** (assegnato dal programma), la **Data Colloquio** (propone la data di oggi), l'**Esito Colloquio**, nove valutazioni a stelle, tutte a 0 all'inizio (**Aspetto Esteriore**, **Comunicazione**, **Comprensione**, **Linguaggio**, **Flessibilita**, **Emotivita**, **Immagine**, **Aspirazioni**, **Motivazione**) e le **Note**. Si salva anche con la sola data. Non compaiono più **Id Richiesta Personale**, **Stato Proposta** e **Accettata**.

Il colloquio si registra solo per persone che sono anche utenti dei servizi al lavoro. Se premete **Pianifica Colloquio** su un allievo che non lo è, il programma non apre la scheda e mostra l'avviso "La persona selezionata non è un utente del Servizio Al Lavoro: il colloquio si registra solo per gli utenti SAL. Inserire prima la persona in Servizi Al Lavoro > Utenti SAL." Chiudete l'avviso con **Ok**.

### Candidature

L'elenco mostra, per ogni persona proposta alla richiesta, **Data Candidatura**, **Nominativo**, **Id Studente** e **Accettato**. Nella barra ci sono solo **Modifica**, **Elimina** e **Aggiorna**: la candidatura nasce da **Proponi Candidato**.

La scheda contiene **Id Richiesta Personale** (in sola lettura), **Data Candidatura**, **Data Colloquio**, **Stato Proposta**, le **Note Candidatura** e le **Note Accettazione**. **Data Colloquio** e **Stato Proposta** sono obbligatori. La **Data Colloquio** la scrivete voi, il programma non ne propone una; senza di essa **Ok** non salva e risponde "Richieste_Pers_Candidature: i campi seguenti devono avere un valore: Data Colloquio". **Stato Proposta** si sceglie fra Non candidabile, Candidabile, Attesa risposta, Proposta accettata e Proposta rifiutata; una candidatura nuova parte da Candidabile.

La casella **Accettato** non è nella scheda, perché dipende dallo stato della proposta: l'esito si imposta con **Stato Proposta**, e una candidatura con "Proposta accettata" risulta accettata nell'elenco e nel contatore **Numero Assunzioni**.
### Corsi Sostenuti/Tirocini, Storico Colloqui, Storico Candidature

Tre elenchi di sola consultazione sulla persona evidenziata:

- **Corsi Sostenuti/Tirocini**: i corsi a cui la persona si è iscritta, con **Data Iscrizione** e **Data Ritiro**.
- **Storico Colloqui**: tutte le schede colloquio della persona, con le valutazioni.
- **Storico Candidature**: le candidature della persona ad altre richieste.

## Curricula Esterni

La voce si apre ma mostra un elenco vuoto: nel database non esiste una tabella dei curricula esterni da cui leggere, e non ha pulsanti per inserire. Anche se il programma prevede una scheda con nominativo, codice fiscale, titolo di studio, privacy, foto e contatti, oggi non si può usare. Non dipende da voi: la voce è un residuo.

## Figure Professionali

L'elenco mostra le figure professionali (**Figura Professionale**, **Area Professionale**), di sola gestione per chi organizza il servizio. Sotto compaiono le persone legate alla figura evidenziata:

- **Utenti**: gli utenti dei servizi al lavoro che hanno dichiarato la figura fra le loro disponibilità: nominativo, codice fiscale, accessi, residenza, sesso, età. Sola consultazione.
- **Studenti**: gli allievi iscritti a un progetto che prepara quella figura: nominativo, codice fiscale, sesso, nascita, progetti attivi, titolo di studio. Sola consultazione.

## Transcodifica GIS

Elenca i progetti che non hanno ancora il **Codice Gis** (sopra l'elenco c'è la barra del filtro, già impostata su "Codice Gis È vuoto"), con **Codice Interno Capac**, **Denominazione Progetto**, **Anno Formativo**, **Ultime Rilevazioni**, **Id Progetto** (il codice regionale), responsabile, tipo di finanziamento, area formativa e date. Non si possono inserire né eliminare progetti da qui. Nella scheda l'unico campo modificabile è **Codice GIS**, da scegliere dall'elenco; tutti gli altri dati del progetto sono in sola lettura.

Quando il progetto riceve il codice, esce dall'elenco: la voce mostra solo i progetti ancora da collegare.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Indicare la data di scadenza del documento (...)." | Nella scheda di un allegato avete scelto un tipo di documento che ha una scadenza obbligatoria. | Scrivete la data di scadenza del documento e salvate. |
| "Sal Richieste Personale: violazione della regola: CHECK((ETA_MASSIMA >= ETA_MINIMA) OR (ETA_MASSIMA = 0)" | **Eta Massima** è più bassa di **Eta Minima** e non è 0. | Correggete le età, o lasciate 0 come massima per non avere limite. |
| "Violazione del vincolo di univocità PK_SAL_RICHIESTE_PROFILI. Tentativo di inserire valori duplicati nella tabella Sal Richieste Profili. Campi: Id Profilo, Id Richiesta Personale." | Avete aggiunto con **Ricerca Profili** una persona già presente nei profili della richiesta. | Non serve aggiungerla di nuovo. Il programma toglie da solo la riga rimasta in sospeso (se la vedeste ancora, premete Annulla (✗) sulla barra dell'elenco **Profili**). |
| "Richieste_Pers_Candidature: i campi seguenti devono avere un valore: Data Colloquio" | Avete premuto **Ok** nella scheda della candidatura senza scrivere la **Data Colloquio**. | Scrivete la data del colloquio e confermate di nuovo. |
| "La persona selezionata non è un utente del Servizio Al Lavoro: il colloquio si registra solo per gli utenti SAL. Inserire prima la persona in Servizi Al Lavoro > Utenti SAL." | Avete premuto **Pianifica Colloquio** su una persona che non è utente dei servizi al lavoro. | Chiudete l'avviso: il colloquio si può registrare solo per gli utenti SAL. |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per l'**Inserimento Lavorativo**: se la cartella è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Servizi Al Lavoro**, dove si registrano gli utenti del servizio, i loro colloqui e le candidature.
- **Aziende**, dove si trovano le anagrafiche delle aziende che fanno la richiesta.
