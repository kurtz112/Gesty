# Pagamenti

In **Pagamenti** si registrano le somme versate dagli allievi all'ente: iscrizione, acconti e saldi, contributi volontari, materiale didattico. Ogni pagamento dice chi ha pagato, per quale progetto, a che titolo, quando e quanto. I pagamenti registrati qui alimentano le colonne degli incassi delle rette nella scheda dell'allievo, in **Destinatari Corsi**. La usa di solito la segreteria amministrativa.

## Dove si trova

Scheda **Formazione** del menu principale, gruppo **Studenti**, pulsante **Pagamenti**. La finestra si intitola "Pagamenti".

I pagamenti di un solo allievo si vedono anche in **Destinatari Corsi**, voce **Pagamenti** sotto l'allievo, ma lì l'elenco è di sola consultazione: si registrano e si correggono solo da qui.

## Come si lavora

1. Aprite **Pagamenti**: l'elenco mostra tutti i pagamenti, dal più recente.
2. Premete **Inserisci**: si apre la scheda **Pagamento**. Compilate **Allievo**, **Progetto**, **Tipo Pagamento**, **Importo Pagamento** e, se il versamento non è di oggi, **Data Pagamento**. I campi obbligatori hanno l'asterisco.
3. Confermate. Se manca un campo obbligatorio il programma vi dice quali mancano e non salva. Se il salvataggio riesce, il pagamento compare in cima all'elenco.
4. Se avete la ricevuta o la contabile, allegatela al pagamento nel riquadro degli allegati (vedete "Allegati del pagamento").
5. Se un pagamento già salvato è sbagliato (importo, data, tipo, progetto o anche l'allievo), correggetelo o annullatelo con **Rettifica** (vedete "Rettifica di un pagamento già salvato").
6. Per controllare quanto ha versato un allievo e quanto gli resta da pagare, aprite la sua scheda in **Destinatari Corsi**, voce **Progetti/Corsi** > **Rette**.

## Come è fatta la schermata

Questa schermata non ha l'albero delle voci a sinistra. In alto c'è la scheda del pagamento evidenziato, con la sua barra (frecce, **Modifica**, **Inserisci**, **Elimina**, **Aggiorna**); sotto, da sinistra a destra, l'elenco **Pagamenti**, l'elenco degli allegati del pagamento e l'anteprima del documento.

![La schermata Pagamenti filtrata su un allievo di prova](../immagini/Pagamenti/Pagamenti-02.png)

Non ci sono filtri propri sopra l'elenco: per trovare i pagamenti di un allievo o di un periodo usate i filtri della griglia, descritti in "Comandi comuni degli elenchi".

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## L'elenco dei pagamenti

L'elenco mostra **Id Pagamento**, **Nominativo Studente**, **Desc Completa Progetto**, **Tipo Pagamento**, **Data Pagamento** e **Note**.

La colonna **Importo Pagamento** c'è ma all'apertura è nascosta: per vederla nell'elenco usate **Colonne...** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi". Lo stesso vale prima di esportare l'elenco, se vi servono gli importi.

L'elenco ha **Inserisci**, **Modifica** ed **Elimina** come gli altri elenchi, più il pulsante **Rettifica**.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Rettifica** | Corregge un pagamento già salvato, anche cambiando l'allievo, oppure lo annulla eliminandolo. Chiede sempre il motivo, che resta registrato (vedete "Rettifica di un pagamento già salvato") | Nessuna | Con un pagamento evidenziato nell'elenco |

## La scheda del pagamento

La scheda ha per titolo **Pagamento** ed è impaginata su tre righe: **Allievo** e **Progetto** affiancati, poi **Tipo Pagamento**, **Data Pagamento** e **Importo Pagamento**, poi **Note**.

| Campo | Che cosa contiene |
|---|---|
| **Allievo** | L'allievo che paga, scelto dall'elenco a discesa, che mostra nominativo e numero |
| **Progetto** | Il progetto a cui si riferisce il pagamento. L'elenco a discesa propone, in ordine alfabetico, i progetti a cui l'allievo è iscritto, più quello già scritto nel pagamento; con **Allievo** vuoto propone tutti i progetti. Scegliete quindi prima l'allievo |
| **Tipo Pagamento** | Il titolo del versamento, scelto fra i tipi previsti dall'ente (per esempio "ISCRIZIONE", "ISCRIZIONE-ACCONTO", "ISCRIZIONE-SALDO", "CONTRIBUTO VOLONTARIO", "MATERIALE DIDATTICO") |
| **Data Pagamento** | Il giorno del versamento; la scheda propone la data di oggi |
| **Importo Pagamento** | La somma versata, maggiore di zero |
| **Note** | Testo libero, per esempio il numero della ricevuta |

Sono obbligatori e segnati con l'asterisco **Allievo**, **Progetto**, **Tipo Pagamento**, **Data Pagamento** e **Importo Pagamento**. Se ne lasciate vuoto uno, il programma elenca i campi che mancano e il pagamento non si salva.

![La scheda di un pagamento nuovo](../immagini/Pagamenti/Pagamenti-01.png)

- **L'importo deve essere maggiore di zero.** Con importo zero o negativo il programma rifiuta il salvataggio con il messaggio "L'importo del pagamento deve essere maggiore di zero.". Un rimborso o una correzione in negativo non si registrano come pagamento: correggete il pagamento sbagliato con **Rettifica**, o annullatelo.
- **Solo le quote di iscrizione contano come incassato.** Nella voce **Rette** dell'allievo la colonna **Incassato (quote)** somma i pagamenti di tipo "ISCRIZIONE", "ISCRIZIONE-ACCONTO" e "ISCRIZIONE-SALDO" dello stesso allievo sullo stesso progetto, e **Residuo** è **Dovuto** meno **Incassato (quote)**. I pagamenti "CONTRIBUTO VOLONTARIO" e "MATERIALE DIDATTICO" vanno nelle colonne **Contributi Volontari** e **Materiale Didattico** e non riducono il residuo. Un tipo diverso da questi cinque non entra in nessuna delle tre colonne.
- **L'allievo di un pagamento già salvato non si cambia dalla scheda.** Se provate a cambiare **Allievo** e a salvare, il programma rifiuta con il messaggio "L'allievo di un pagamento gia' salvato non si puo' cambiare: eliminare il pagamento e registrarlo di nuovo sull'allievo corretto.". Prima il cambio si perdeva in silenzio: la scheda si chiudeva senza messaggi e il pagamento restava sull'allievo di prima. Per spostare un pagamento su un altro allievo usate **Rettifica**, che lo consente e ne registra il motivo.

Il **Tipo Pagamento** si sceglie fra quelli già previsti; l'elenco a discesa mostra solo il tipo.

## Rettifica di un pagamento già salvato

Con **Rettifica** correggete o annullate un pagamento senza perdere traccia del perché. Evidenziate il pagamento nell'elenco e premete **Rettifica**: il programma guida con una serie di piccole finestre, tutte intitolate "Rettifica pagamento". In ogni finestra **Annulla** chiude l'intera rettifica senza cambiare nulla.

1. Si apre la finestra con i dati del pagamento (allievo, tipo, data, importo). Scegliete "Correggi i dati del pagamento" oppure "Annulla il pagamento (lo elimina)".

   ![La prima finestra della rettifica](../immagini/Pagamenti/Pagamenti-03.png)

2. Se correggete, il programma chiede uno dopo l'altro **Importo**, **Data del pagamento**, **Tipo di pagamento** e **Note**; ogni finestra parte dal valore attuale, quindi lasciate com'è ciò che non cambia. Poi domanda "Cambiare anche l'allievo o il progetto del pagamento?": con **Sì** cercate l'allievo scrivendo cognome, nome o codice fiscale (almeno 3 caratteri, sono mostrati i primi 50 trovati) e scegliete il progetto fra quelli a cui l'allievo è iscritto; il progetto attuale resta sempre fra le scelte, con la dicitura "(progetto attuale)".
3. Se annullate, il programma avverte che il pagamento sarà eliminato, che l'operazione non si può annullare e che, se il pagamento ha allegati, l'eliminazione si ferma e va prima tolto l'allegato. Rispondete **Sì** per procedere.
4. In ogni caso il programma chiede infine il motivo ("Motivo della rettifica (obbligatorio)"), di al massimo 255 caratteri. Senza motivo non si procede: la finestra si ripresenta.

![La rettifica di un pagamento](../immagini/Pagamenti/Pagamenti-d1.png?larghezza=604)

Dove resta il motivo:

- **Correzione.** Il motivo, con i campi cambiati e il valore di prima di ciascuno, si aggiunge in fondo alle note del pagamento, con la data della rettifica. Se avete cambiato solo le note, il motivo si aggiunge comunque.
- **Annullamento.** Il pagamento sparisce dall'elenco, quindi le note non bastano: i suoi dati (allievo, progetto, tipo, data, importo, note) e il motivo si scrivono nel registro delle operazioni del programma, con la data e l'utente che ha annullato.

⚠️ Un pagamento con allegati non si annulla: il programma si ferma con il messaggio sull'eliminazione di documenti allegati (vedete "Se il programma rifiuta") e non cambia nulla, nemmeno il registro. Eliminate prima gli allegati.

## Allegati del pagamento

Accanto all'elenco dei pagamenti c'è l'elenco degli allegati del pagamento evidenziato, con titoli di colonna comprensibili (per esempio **Tipo**, **Descrizione**, **Nome File**, **Inserito Il**); i dati tecnici non compaiono più. A destra c'è l'anteprima del documento. L'elenco non ha **Inserisci**: il documento si aggiunge con **Importa File** dell'anteprima. **Elimina** toglie il documento dall'elenco senza cancellare il file. Se a un allegato assegnate un tipo di documento che prevede una scadenza, la data di scadenza diventa obbligatoria.

⚠️ Un pagamento con allegati non si elimina: prima vanno eliminati gli allegati. È una protezione voluta, perché la ricevuta di un pagamento cancellato resterebbe senza riferimento.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| Elenco dei campi obbligatori mancanti | Avete lasciato vuoto almeno uno fra **Allievo**, **Progetto**, **Tipo Pagamento**, **Data Pagamento**, **Importo Pagamento** | Compilate i campi elencati e salvate di nuovo |
| "L'importo del pagamento deve essere maggiore di zero." | L'importo è zero o negativo | Scrivete un importo maggiore di zero |
| "L'allievo di un pagamento gia' salvato non si puo' cambiare: eliminare il pagamento e registrarlo di nuovo sull'allievo corretto." | Avete cambiato **Allievo** su un pagamento già salvato | Annullate la modifica e usate **Rettifica** per spostare il pagamento su un altro allievo |
| "Il motivo della rettifica e' obbligatorio." | In **Rettifica** avete lasciato vuoto il motivo | Scrivete il motivo e confermate |
| "Il motivo e' troppo lungo: ... caratteri su 255 consentiti." | Il motivo supera i 255 caratteri | Accorciatelo |
| "Nessun dato del pagamento e' stato cambiato: niente da rettificare." | In **Rettifica** non avete cambiato nulla rispetto al pagamento salvato | Cambiate almeno un dato, oppure rinunciate |
| "Salvare o annullare la modifica in corso prima di rettificare il pagamento." | Il pagamento è aperto in modifica nella scheda | Salvate o annullate la modifica, poi premete **Rettifica** |
| "Scrivere almeno 3 caratteri." | Nella ricerca dell'allievo di **Rettifica** avete scritto meno di tre caratteri | Scrivete almeno tre caratteri |
| "Nessun allievo trovato: provare con un altro testo." | La ricerca dell'allievo di **Rettifica** non ha trovato nessuno | Provate con un altro cognome, nome o codice fiscale |
| "Impossibile eliminare: all'elemento sono ancora collegati documenti allegati. Rimuoverli prima di procedere." | State eliminando o annullando un pagamento che ha allegati | Eliminate prima gli allegati, se l'eliminazione è davvero voluta |
| "Indicare la data di scadenza del documento (...)." | Il tipo di allegato scelto prevede una scadenza | Compilate la data di scadenza dell'allegato |

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per i pagamenti, nella cartella **Pagamenti**; se la cartella è vuota, per il vostro ente non ne sono state predisposte. L'elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro, come descritto in "Comandi comuni degli elenchi": ricordate di mostrare prima la colonna **Importo Pagamento**.

## Voci e comandi riservati

Nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere la schermata o i suoi pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Destinatari Corsi**, voci **Pagamenti** e **Progetti/Corsi** > **Rette** dell'allievo.
