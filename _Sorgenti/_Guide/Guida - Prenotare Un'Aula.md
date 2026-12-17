---
data: 2026-12-17
modulo: PrenotazioniAule
aree: Aule e prenotazioni
requisiti: GESTY-AUL-001, GESTY-AUL-003, GESTY-AUL-004, GESTY-AUL-005, GESTY-AUL-006, GESTY-AUL-007, GESTY-AUL-008, GESTY-AUL-009, GESTY-AUL-010, GESTY-AUL-011, GESTY-AUL-012, GESTY-AUL-013, GESTY-AUL-014, GESTY-AUL-015, GESTY-AUL-016
form: TFormPrenotazioniAule
verificata: 2026-12-17, sulla specifica
schermate: aggiornate
categoria: Utenti
status: Review
destinatario: cliente
sessione: "Guide utente prenotazione aule e riunioni"
---

# Come prenotare un'aula in Gesty

Questa guida spiega come riservare un'aula o uno spazio per un'attività, come trovare un'aula libera quando non si sa quale scegliere, come prenotare la stessa aula per più settimane di fila e come rinunciare a una prenotazione.

Per capire subito da dove cominciare, seguite lo schema: la strada dipende da quello che sapete.

```mermaid
flowchart LR
  A[Devo prenotare un'aula] --> B{Conosco aula e orario?}
  B -->|Sì| C{L'attività si ripete?}
  B -->|No| D[Ricerca Aule Libere]
  C -->|No| E[Doppio clic sull'orario libero]
  C -->|Sì| F[Pulsante Prenota: periodo]
  D --> G[Doppio clic sulla combinazione]
  E --> H[Finestra Prenotazione Aula: oggetto e OK]
  G --> H
  F --> I[Giorni, orari e periodo, poi OK]
```

## Aprire il calendario delle aule

Dal menu **Accoglienza e Agende** scegliete **Prenotazioni Aule**. Si apre un calendario simile a quello di Outlook:

- a destra trovate l'elenco **Seleziona Aule**: spuntate una o più aule per vederne le prenotazioni affiancate. Se le aule sono molte, potete restringere l'elenco alla vostra sede;
- in alto ci sono i pulsanti per cambiare vista (**Giorno**, **Settimana**, **Mese**), per spostarsi avanti e indietro nel tempo e per tornare a oggi;
- ogni prenotazione compare come un riquadro colorato nella colonna della sua aula.

Per vedere le aule affiancate, come nella schermata qui sotto, scegliete la vista **Giorno**: ogni aula spuntata diventa una colonna. Nella vista **Settimana** si vedono i giorni di una sola aula.

Il calendario si può aggiornare da solo a intervalli regolari: utile se più colleghi prenotano nello stesso momento. L'intervallo si sceglie dalla barra in alto e il programma lo ricorda.

![Calendario delle aule, vista Giorno, con tre aule affiancate e una prenotazione per ciascuna](immagini/calendario-aule.png){width=16cm}

## Prenotare un'aula di cui conoscete già nome e orario

1. Selezionate l'aula nell'elenco a destra.
2. Portatevi sul giorno desiderato.
3. Fate **doppio clic** sull'orario libero in cui volete iniziare (oppure usate il pulsante **Nuovo**).
4. Si apre la finestra **Prenotazione Aula**, con aula, giorno e orario già compilati. Controllate l'**ora di fine**, scrivete nell'**oggetto** a cosa serve l'aula e, se l'attività riguarda un corso o un progetto, indicateli.
5. Premete **OK**.

![Finestra Prenotazione Aula](immagini/finestra-prenotazione.png){width=14cm}

La prenotazione compare subito nel calendario.

## Trovare un'aula libera

Se non sapete quale aula sia disponibile, usate il riquadro **Ricerca Aule Libere**, scheda **Date libere per aula**:

1. Indicate la **sede** e, se vi interessa un'aula precisa, l'**aula**. Lasciando vuota l'aula, il programma cerca fra tutte.
2. Indicate il periodo (**Dal giorno** / **Al giorno**) e la fascia oraria (**Dalle ore** / **Alle ore**).
3. In **Durata evento** scrivete quanti minuti vi serve l'aula.
4. In **Granularità** indicate ogni quanti minuti il programma deve provare un nuovo orario di inizio: con 60 propone solo orari a ore intere, con 30 anche le mezz'ore.
5. Premete **Cerca**.

![Ricerca Aule Libere, scheda Date libere per aula](immagini/ricerca-aule-libere.png){width=12cm}

Compare l'elenco delle combinazioni di giorno e orario libere. Fate **doppio clic** su quella che vi va bene (oppure premete **Prenota**): si apre la finestra della prenotazione già compilata, e basta completare l'oggetto e premere **OK**.

Un clic su un giorno del calendario compila da solo la data di inizio della ricerca, a partire da quel giorno e per i 30 giorni successivi.

## Prenotare la stessa aula per un periodo

Per un'attività che si ripete (per esempio ogni martedì e giovedì per due mesi) non serve inserire le prenotazioni una per una:

1. Selezionate l'aula e premete **Prenota** nella barra del calendario.
2. Nella finestra che si apre indicate **Aula**, **Oggetto**, eventualmente **Progetto** e **Corso**, e il periodo (**Dal Giorno** / **Al Giorno**).
3. Spuntate i giorni della settimana interessati e, per ciascuno, l'**ora di inizio** e l'**ora di fine**: possono essere diverse da un giorno all'altro.
4. Premete **OK**.

![Prenotazione per un periodo: giorni della settimana, ora di inizio e ora di fine](immagini/prenotazione-periodo.png){width=11cm}

Se anche un solo giorno del periodo si sovrappone a una prenotazione esistente, il programma si ferma, dice quale giorno e chi occupa l'aula, e non crea nessuna prenotazione: non restano periodi inseriti a metà.

::: {custom-style="Avviso"}
**Attenzione.** L'opzione **Eliminazione Prenotazioni** non crea prenotazioni: cancella definitivamente le **vostre** prenotazioni attive di quell'aula che cadono nei giorni e negli orari scelti. Quelle dei colleghi e quelle annullate restano. Prima di procedere il programma chiede conferma.
:::

I giorni in cui la sede è chiusa e non consente di prenotare vengono saltati senza messaggio: gli altri giorni del periodo vengono inseriti normalmente.

## Copiare le prenotazioni

Con il tasto destro su una prenotazione o su un giorno trovate i comandi **Copia Prenotazione**, **Copia Prenotazioni Giorno**, **Copia Prenotazioni Settimana** e **Taglia Prenotazione**. Spostatevi poi sul giorno o sulla settimana di destinazione e scegliete **Incolla Prenotazioni**. È il modo più rapido per replicare una settimana tipo.

Si copiano solo le prenotazioni attive, senza le note. Se nella destinazione c'è già una prenotazione per la stessa aula alla stessa ora di inizio, o la copia si sovrappone a un'altra occupazione, il programma si ferma e non copia nulla, neppure il resto del giorno o della settimana.

## Modificare una prenotazione

Fate **doppio clic** sulla prenotazione, correggete quello che serve e premete **OK**.

Chi può modificare dipende dall'aula: per alcune può farlo chiunque, per altre solo chi ha inserito la prenotazione oppure solo chi ha un permesso apposito. Se il programma rifiuta la modifica, rivolgetevi a chi ha prenotato o al responsabile delle aule.

## Rinunciare a una prenotazione

Le prenotazioni **non si cancellano, si annullano**: così resta traccia di chi aveva prenotato e di quando ha rinunciato, e l'aula torna libera per gli altri.

1. Aprite la prenotazione con un doppio clic.
2. Spuntate **Annullata** e scrivete il **motivo** della rinuncia.
3. Premete **OK**.

![Prenotazione annullata: casella Annullata spuntata e motivo della rinuncia](immagini/prenotazione-annullata.png){width=14cm}

Data, ora e utente dell'annullamento li registra il programma da solo. Se cercate di cancellare la prenotazione, il programma ve lo impedisce con un messaggio che lo ricorda.

## Aule che richiedono un'autorizzazione

Alcune aule si possono usare solo dopo l'autorizzazione di un responsabile. In questo caso, dopo aver salvato la prenotazione, riapritela e premete **Richiedi Autorizzazione**: il programma prepara un messaggio di posta per il responsabile. Quando il responsabile autorizza, la prenotazione risulta autorizzata e il pulsante non serve più.

Lo schema riassume come cambia lo stato di una prenotazione. Appena salvata, la prenotazione è già autorizzata se l'aula non richiede l'autorizzazione; altrimenti è in attesa del responsabile. In ogni momento si può annullare.

```mermaid
flowchart LR
  A[In attesa di<br/>autorizzazione] -->|il responsabile<br/>autorizza| B[Autorizzata]
  A -->|annullo| X[Annullata:<br/>l'aula torna libera]
  B -->|annullo| X
```

## Riepilogo delle occupazioni

La scheda **Riepilogo Occupazioni** elenca le occupazioni delle aule, filtrate per periodo e per aula. Per stampare il calendario usate **Anteprima**, per portarlo in Excel **Esporta**.

## Se il programma rifiuta la prenotazione

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| Risulta un'altra prenotazione per l'aula | Un'altra prenotazione si sovrappone; il messaggio dice giorno, orario e chi ha prenotato | Scegliete un altro orario o un'altra aula, oppure usate la ricerca delle aule libere |
| L'aula risulta prenotata per la formazione collettiva / Risulta una riunione per l'aula | In quell'orario l'aula è occupata da una lezione o da una riunione | Come sopra |
| L'aula risulta inagibile per… | L'aula non è utilizzabile in quel giorno, per il motivo indicato | Scegliete un'altra aula |
| La sede risulta chiusa per… | Quel giorno la sede è chiusa e non consente prenotazioni | Scegliete un altro giorno |
| Utente non autorizzato alla prenotazione dell'aula | L'aula è riservata a un elenco di persone e voi non ne fate parte | Chiedete al responsabile delle aule di prenotarla per voi o di aggiungervi all'elenco |
| Non è consentito prenotare l'aula con più di N giorni di anticipo | Per le attività che non riguardano un corso o un progetto c'è un limite di anticipo | Prenotate più avanti, oppure collegate la prenotazione al corso o al progetto se l'attività li riguarda |
| Solo l'utente che ha inserito la prenotazione può modificarla | Per quell'aula le prenotazioni le modifica solo chi le ha fatte | Chiedete a quella persona di fare la modifica |

Se la prenotazione è per oggi, i colleghi che hanno chiesto di essere avvisati ricevono una notifica.
