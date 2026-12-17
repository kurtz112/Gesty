# Piani Individuali

In **Piani Individuali** si tengono i piani personalizzati degli studenti: per ogni studente iscritto a un progetto, il periodo del piano, i servizi che gli vanno erogati con le ore previste, gli incarichi dei docenti che li erogano e le presenze registrate. Da qui si vede a colpo d'occhio quante ore sono state attribuite, quante svolte e quante ne restano. La usano di solito il tutor e chi coordina i percorsi individuali.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Studenti**, pulsante **Piani Individuali**.

Un piano nuovo si crea anche da **Progetti Servizi**, con **Nuovo Piano Personale** nell'elenco dei piani personalizzati del progetto: in quel caso progetto e data di inizio sono già proposti.

![La schermata Piani Individuali con un piano di prova](../immagini/PianiIndividuali/PianiIndividuali-01.png)

## Come si lavora

1. Aprite **Piani Individuali** e scegliete nei filtri l'ente e l'anno formativo del progetto.
2. Premete **Nuovo Piano Individuale**: nella prima pagina scegliete progetto, studente, tutor e periodo, poi premete **Continua**.
3. Nella pagina **Servizi Erogati** premete **Aggiungi Servizi**, spuntate i servizi del piano e correggete le ore previste (**Ore Pip**). Premete **Continua** e, nel riepilogo, **Conferma**.
4. Se serve il corso, aprite il piano con **Modifica** e sceglietelo in **Id Corso**.
5. Sul piano evidenziato, nella voce **Incarichi**, premete **Nuovo Incarico** per incaricare il docente o l'operatore che erogherà i servizi.
6. Registrate le lezioni nella voce **Presenze Individuali**.
7. A percorso finito, aprite il piano con **Modifica** e cambiate **Stato** e **Rendicontata**.

![Il percorso di un piano individuale](../immagini/PianiIndividuali/PianiIndividuali-g17_1.png?larghezza=491)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci. La prima, **Piani Individuali**, è l'elenco dei piani; le altre sono voci annidate sotto di lei e mostrano, nel riquadro sotto l'elenco, i dati del piano evidenziato.

| Voce | Che cosa contiene |
|---|---|
| **Piani Individuali** | Un piano per riga |
| **Servizi** | I servizi del piano, con le ore previste, attribuite, svolte e residue |
| **Incarichi** | Gli incarichi collegati al piano |
| **Ore Rilevate** | Le ore registrate sugli incarichi del piano |
| **Presenze Individuali** | Le lezioni individuali dello studente su questo piano |
| **Presenze Collettive** | Le presenze dello studente alle lezioni di gruppo dello stesso progetto (sola consultazione) |
| **Allegati** | I documenti del piano |

Sopra l'elenco dei piani ci sono due filtri, **Ente** e **Anno Formativo**: l'anno è quello del progetto del piano. All'apertura **Ente** vale l'ente su cui lavorate e **Anno Formativo** l'anno formativo in corso; in **Ente** potete scegliere anche "Tutti".

Dopo una modifica ai servizi, premete **Aggiorna** della barra superiore per rivedere i totali: **Aggiorna** della barra dell'elenco dei piani non ricarica il riquadro dei servizi.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Piani Individuali

L'elenco mostra tutti i dati del piano, nell'ordine: numero del piano, progetto, corso, ente e sede, studente, **Identificativo**, **Rdc**, tutor, l'elenco dei servizi, **Fascia**, **Data Inizio**, **Data Fine**, **Stato**, **Colore**, **Faldone**, **Rendicontata**, i numeri degli incarichi, i totali delle ore, **Percentuale Completamento** e **Note**. I titoli delle colonne riprendono i nomi dei dati (per esempio "Id Piano Personalizzato", "Nominativo Studente"). La barra ha **Modifica**, **Elimina** e **Aggiorna**; al posto di **Inserisci** c'è **Nuovo Piano Individuale**.

### La scheda del piano

![La scheda di un piano di prova](../immagini/PianiIndividuali/PianiIndividuali-05.png)

- **Id Piano Personalizzato** è il numero del piano e non si modifica.
- **Codice Interno Capac** è il progetto del piano. La tendina propone solo il progetto del piano: il progetto di un piano già salvato non si cambia. Se il progetto è sbagliato, create il piano giusto ed eliminate quello sbagliato.
- **Id Corso** propone i corsi del progetto e si può lasciare vuoto; nella creazione guidata non compare, si aggiunge qui. Lo studente deve essere iscritto proprio a quel corso: scegliendo il corso, **Id Studente** si svuota e va scelto di nuovo, e se lo studente non è iscritto a quel corso **Ok** viene rifiutato (vedete "Se il programma rifiuta").
- **Tutor** si sceglie fra le persone registrate come tutor.
- **Stato** vale "ASSEGNATA" finché il percorso è in corso; a percorso finito si sceglie "CONCLUSA POSITIVAMENTE", "CONCLUSA NEGATIVAMENTE" o "RINUNCIA".
- **Data Inizio** non può essere successiva all'inizio di un servizio del piano, e **Data Fine** non può essere precedente alla fine di un servizio: il programma controlla le due date, anche quando cambiate la sola data di fine (vedete "Se il programma rifiuta").
- **Elenco Incarichi Attribuiti** e i campi delle ore (**Ore Attribuite**, **Ore Non Attribuite**, **Ore Effettuate**, **Ore Non Svolte**, **Ore Residue**, **% Compl.**, mostrata come barra) sono calcolati dai servizi e non si scrivono (vedete "Come si contano le ore").

La barra della scheda ha anche **Nuovo Piano Individuale** e **Genera Documentazione**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuovo Piano Individuale** | Apre la creazione guidata del piano (vedete sotto). Alla conferma il piano compare nell'elenco. | Nessuna | Nell'elenco dei piani e nella scheda |
| **Genera Documentazione** | Apre la finestra "Reports" sulla cartella **Piani Individuali**, la stessa di **Stampa** della barra superiore. | Nessuna | Nell'elenco dei piani e nella scheda |

### La creazione guidata "Inserimento Piani Personalizzati"

La finestra si intitola "Inserimento Piani Personalizzati" e ha in basso i pulsanti **Indietro**, **Continua** (nell'ultima pagina **Conferma**), **Annulla** e **Guida**. Le pagine sono tre.

![Prima pagina della creazione guidata](../immagini/PianiIndividuali/PianiIndividuali-02.png)

1. **Inserimento Piano Personalizzato**: **Progetto**, **Studente**, **Data Inizio** e **Data Fine** sono obbligatori; **Stato** è già "ASSEGNATA". **Identificativo**, **Tutor**, **Fascia**, **Faldone**, **Rendicontata** e **Note** sono facoltativi. **Studente** propone gli iscritti al progetto scelto.
2. **Servizi Erogati**: **Aggiungi Servizi** apre la finestra "Servizi" con i servizi non ancora presenti nel piano; spuntate quelli che servono e premete **Ok**. Ogni servizio entra con le date del piano, **Ore Pip** 1,00 e **Parametro Dote** 0,00: correggete **Ore Pip** nell'elenco.
3. **Conferma**: il riepilogo con il numero del piano, lo studente, il progetto e i servizi. **Conferma** chiude la finestra. Senza almeno un servizio la conferma è rifiutata.

![Pagina Servizi Erogati con due servizi](../immagini/PianiIndividuali/PianiIndividuali-03.png)

Con **Annulla** il programma chiede "Annullare l'inserimento del piano? I dati inseriti non saranno salvati." e, se rispondete di sì, non resta né il piano né l'iscrizione dello studente. Così non si ritrovano nell'elenco piani senza servizi.

**Aggiungi Studente**, sulla prima pagina, iscrive un nuovo studente al progetto che avete scelto nel campo **Progetto**, con la data di inizio del piano come data di iscrizione. Il progetto va quindi scelto prima: se manca, il programma risponde "Scegliere prima il progetto del piano." e l'iscrizione non parte.

## Servizi

![La voce Servizi del piano di prova](../immagini/PianiIndividuali/PianiIndividuali-06.png)

L'elenco mostra **Servizio Erogato**, **Data Inizio**, **Data Fine**, le ore (**Ore Attribuite**, **Ore Non Attribuite**, **Ore Pip**, **Ore Effettuate**, **Ore Non Svolte**, **Ore Residue**), **Percentuale Completamento**, **Parametro Dote** e il valore della dote a consuntivo.

Nella scheda sono obbligatori **Servizio Erogato**, **Data Inizio**, **Data Fine** e **Ore Pip**, che deve essere maggiore di zero. La data di inizio del servizio non può precedere quella del piano. Il programma controlla entrambe le date: un servizio deve cominciare non prima dell'inizio del piano e finire non dopo la fine del piano, anche quando cambiate solo la data di fine. Il programma rifiuta anche di accorciare il piano prima della fine di un suo servizio (vedete "Se il programma rifiuta"). ⚠️ Alcuni servizi già registrati hanno date che non rispettano questa regola: alla prossima modifica delle date di quel servizio, o del suo piano, il programma li rifiuterà finché non correggete le date. **Ore Non Svolte** si scrive a mano: sono le ore attribuite che non verranno fatte, e riducono le residue.

### Come si contano le ore

| Valore | Come si ottiene |
|---|---|
| **Ore Pip** | Le ore previste dal piano per il servizio, scritte a mano |
| **Ore Attribuite** | Le ore del servizio assegnate agli incarichi collegati al piano; quelle degli incarichi di sostituzione si sottraggono |
| **Ore Non Attribuite** | **Ore Pip** meno **Ore Attribuite**: le ore ancora da affidare a qualcuno |
| **Ore Effettuate** | Le ore rilevate sugli incarichi del piano per quel servizio |
| **Ore Residue** | **Ore Attribuite** meno **Ore Effettuate** meno **Ore Non Svolte** |
| **% Compl.** | Quanta parte delle ore attribuite è stata svolta; 0% quando non ci sono ore attribuite; con ore attribuite arriva al 100% quando non restano ore residue |

Un servizio senza incarichi ha zero ore attribuite e risulta quindi allo 0%.

Il valore della dote compare solo a chi ha il permesso **Budget**; agli altri risulta zero.

## Incarichi

![La voce Incarichi con il pulsante Nuovo Incarico](../immagini/PianiIndividuali/PianiIndividuali-07.png)

L'elenco mostra gli incarichi collegati al piano, con tutti i loro dati, in sola consultazione: la barra ha **Aggiorna** e, al posto di **Inserisci**, **Nuovo Incarico**. **Modifica** ed **Elimina** non ci sono: un incarico si corregge o si elimina dalla schermata degli incarichi, così non si cancella un incarico per errore da qui.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Nuovo Incarico** | Apre la finestra "Inserimento Incarico" con l'intestazione "Inserimento Incarico Da Piano Individuale", con il tutor del piano come **Collaboratore Incaricato** e il progetto e il periodo del piano già proposti. La procedura è quella delle richieste di incarico, con tutti i suoi controlli e autorizzazioni. | Nessuna | Nell'elenco degli incarichi, con un piano evidenziato |

## Ore Rilevate e Presenze Collettive

**Ore Rilevate** mostra le ore registrate sugli incarichi del piano: anno formativo, data, orario, tipo incarico, supplenza, tipologia incarico, servizio erogato, periodo dell'incarico e **Ore**, con il conteggio delle righe in fondo. Con l'elenco vuoto la barra ha solo **Inserisci** e **Aggiorna**; **Inserisci** apre la scheda delle ore con progetto e piano già proposti. Quando c'è almeno un rilevamento compaiono anche **Modifica** ed **Elimina**.

![Ore Rilevate con il rilevamento di un incarico PIP](../immagini/PianiIndividuali/PianiIndividuali-10.png)

**Presenza con Stato Presenza "PRESENTE" e ore rilevate.** Quando salvate una presenza individuale con Stato Presenza "PRESENTE", **Calcolare** spuntato e un incarico indicato, il programma crea da solo il rilevamento delle ore: lo trovate in **Ore Rilevate** e conta nelle **Ore Effettuate** del servizio (premete **Aggiorna** della barra superiore per rivedere i totali). Se eliminate la presenza, sparisce anche il rilevamento.

Questo vale per gli incarichi di un tipo che prevede la verifica del piano personalizzato, per esempio **PIP**. Se l'incarico è di un tipo che non la prevede, per esempio **Docenza**, il rilevamento viene creato ma senza piano e senza servizio: non compare in **Ore Rilevate** del piano e non fa salire le **Ore Effettuate**. Per far contare le ore sul piano scegliete un incarico di tipo PIP collegato al piano e al servizio.

**Presenze Collettive** è di sola consultazione: la barra ha solo **Aggiorna**. Mostra le presenze dello studente alle lezioni di gruppo del progetto.

## Presenze Individuali

Qui si registrano le lezioni individuali dello studente. La barra ha **Modifica**, **Inserisci**, **Elimina** e **Aggiorna**.

![La scheda di una presenza individuale di prova](../immagini/PianiIndividuali/PianiIndividuali-08.png)

Nella scheda:

- sono obbligatori **Data Lezione**, **Ora Inizio**, **Id Risorsa** (il docente), **Tipo Incarico** e **Servizio Erogato**;
- **Data Lezione** non può essere nel futuro: il programma risponde subito "Data non valida.";
- **Durata** è in minuti e parte da 60; **Ora Fine** si calcola da sola;
- **Id Incarico** lo propone il programma appena sono compilati docente, tipo incarico, data e orario. Se resta vuoto, il docente non ha un incarico adatto per quel piano e quel servizio, o non ha più ore;
- **Stato Presenza** parte da "PRESENTE" e **Calcolare** è già spuntato: solo le presenze con **Calcolare** contano nei totali e nei controlli.

Il programma rifiuta la presenza se lo studente ha già un'altra presenza nella stessa fascia oraria, o se il docente ha già ore registrate in quell'orario su un altro incarico. Eliminando una presenza, dopo la domanda "Elimino il record?", si eliminano anche le ore che aveva generato.

## Allegati

I documenti del piano. L'elenco ha solo **Aggiorna**: il documento si aggiunge con **Importa File**, nel riquadro di anteprima accanto all'elenco. Se a un allegato assegnate un tipo di documento che prevede una scadenza, la data di scadenza diventa obbligatoria.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Date servizio non congruo con il piano personalizzato." | Il servizio comincia prima del piano o finisce dopo la fine del piano | Correggete le date del servizio o allargate il piano |
| "Esistono servizi con date incongrue." | Avete spostato l'inizio o la fine del piano e un servizio comincia prima o finisce dopo | Spostate prima le date del servizio |
| "Scegliere prima il progetto del piano." | Avete premuto **Aggiungi Studente** nella creazione guidata senza aver scelto il progetto | Scegliete il **Progetto** e riprovate |
| "Progetti Piani Pers Servizi: violazione della regola: ORE_PIP>0" | **Ore Pip** è zero | Scrivete le ore previste del servizio |
| "Le ore devono essere maggiori di zero." | Nella creazione guidata **Ore Pip** di un servizio è zero | Scrivete le ore previste del servizio |
| "Aggiungere almeno un servizio al piano prima di confermare." | Avete premuto **Conferma** nella creazione guidata senza nessun servizio | Tornate con **Indietro** a **Servizi Erogati** e aggiungeteli |
| "Relazione violata tra le tabelle Progetti Piani Personalizzati e Studenti Progetti. ..." | Lo studente non è iscritto al corso scelto in **Id Corso** | Togliete il corso, o iscrivete lo studente a quel corso |
| "Valore non valido per il campo ... ID_STUDENTE ..." | **Id Studente** è rimasto vuoto dopo la scelta del corso | Scegliete di nuovo lo studente |
| "Relazione violata tra le tabelle Progetti Piani Pers Servizi e Progetti Piani Personalizzati. ..." | State eliminando un piano che ha ancora dei servizi | Eliminate prima i servizi (e prima ancora i loro incarichi e presenze), poi il piano |
| "Data non valida." | La data della lezione è nel futuro | Registrate la lezione quando è stata fatta |
| "Esistono rilevamenti presenze individuali per lo studente ..." (o "registro collettivo", "presenze sostegno", "tirocini") | Lo studente risulta già presente altrove nella stessa fascia oraria | Controllate data e ora |
| "Superato il numero di ore massimo per il servizio erogato." | Le ore registrate superano le residue del servizio | Attribuite altre ore all'incarico o correggete la durata |
| "Le ore inserite superano il monte ore residuo per l'incarico. ..." | L'incarico del docente non ha più ore | Rivolgetevi al responsabile dell'incarico |
| "Rifiuto per permesso mancante: serve "SIUF.ModificaPresenzeTrasmesse"" | Le presenze di quel giorno sono già state trasmesse al SIUF | Chiedete a chi ha il permesso |
| "Indicare la data di scadenza del documento (...)." | Il tipo di allegato scelto ha una scadenza | Compilate la data di scadenza |

Per i rifiuti della richiesta d'incarico vedete la guida delle richieste di incarico.

## Stampe ed esportazioni

**Genera Documentazione** e **Stampa** della barra superiore aprono la finestra "Reports" sulla cartella **Piani Individuali**, con le stampe che la vostra installazione ha predisposto per i piani. Ogni elenco si esporta come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

| Permesso | Che cosa cambia qui |
|---|---|
| **Budget** | Senza, il valore della dote dei servizi risulta zero |
| **SIUF.ModificaPresenzeTrasmesse** | Serve per inserire, modificare o eliminare presenze individuali di giorni già trasmessi al SIUF |
| **Incarichi.Supervisore**, **Incarichi.Attivazione** e gli altri permessi degli incarichi | Valgono in **Nuovo Incarico**, come nella richiesta di incarico |

Voci e pulsanti della schermata non hanno un permesso proprio; un amministratore può nasconderli con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Progetti Servizi**, da cui si iscrivono gli studenti e si creano i piani di un progetto con **Nuovo Piano Personale**.
- **Registro Studenti**, per le presenze alle lezioni di gruppo.
