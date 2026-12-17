# Importare l'orario da Untis

Untis è il programma con cui alcuni enti preparano l'orario scolastico. Questa guida spiega come portare in Gesty le lezioni esportate da Untis e come collegare i nomi usati in Untis (classi, docenti, aule, materie) a progetti, docenti, aule e materie di Gesty. Il lavoro si fa nella schermata **Calendario Corsi**, scheda **Import File Untis**.

## Prima di cominciare

- Il file esportato da Untis deve essere raggiungibile dal vostro computer.
- I progetti, i docenti, le aule e le materie a cui collegare i nomi di Untis devono già esistere in Gesty.

⚠️ L'elaborazione di un file cambia il calendario reale di tutti i progetti presenti nel file: data, ora, materia, aula e docente delle lezioni importate tornano quelli di Untis anche se erano stati corretti a mano. Le lezioni con il registro firmato non vengono toccate; quelle con ore già rilevate conservano docente e incarico.

## Importare un file

1. Aprite **Calendario Corsi** (scheda **Formazione**, gruppo **Corsi**) e passate alla scheda **Import File Untis**.
2. Premete **Importa File Untis**: si apre la finestra "Apri" per scegliere il file; se ne possono scegliere più di uno.
3. Confermate con **Apri**. Ogni file viene registrato nell'elenco dei file ed elaborato subito.
4. Al termine leggete il messaggio: se alcune righe non sono state importate per intero, completate le transcodifiche (sezione successiva) ed elaborate di nuovo il file.

![Importare un file e completare le transcodifiche](../immagini/Orario/Importare-l'orario-da-Untis-d1.png?larghezza=567)

La scheda ha tre parti: a sinistra l'elenco dei file importati; a destra l'elenco **Transcodificare** e le quattro tabelle di transcodifica; sotto, **Righe File Orario** con le righe del file evidenziato.

Come lavora l'elaborazione:

- crea o aggiorna le lezioni dei progetti collegati e, per ogni progetto, cancella nel periodo coperto dal file le lezioni nate da file Untis precedenti che il file non contiene più;
- restano sempre le lezioni inserite a mano o generate, quelle con registro firmato o con presenze registrate;
- prevale il file importato per ultimo: rielaborare un file vecchio non riporta indietro il calendario;
- ogni file si elabora per intero o per nulla: un errore (per esempio un'aula inagibile) ferma quel file e i successivi; i file già elaborati restano.

## Collegare i nomi di Untis

Ogni nome nuovo che compare in un file diventa da solo una riga vuota in una delle quattro linguette a destra: **Progetti** (classe e anno formativo), **Docenti**, **Aule**, **Materie**.

1. Guardate l'elenco **Transcodificare**: conta, per ciascuna tabella, i nomi ancora da collegare.
2. Aprite la linguetta interessata, evidenziate la riga e premete **Modifica**.
3. Nella scheda scegliete il progetto, il docente, l'aula o la materia di Gesty corrispondente. Nella scheda dei progetti ("Untis_ Progetti") il nome Untis è in sola lettura e la casella del progetto, intitolata **Id Progetto**, mostra la denominazione del progetto. Lasciate com'è anche **Anno Formativo**, che insieme al nome identifica la classe.
4. Confermate con **Ok**.
5. Tornate all'elenco dei file, selezionate il file e premete **Elabora File**: il programma chiede "Si desidera elaborare i files selezionati?" e rielabora i file selezionati, uno dopo l'altro.

Il nome Untis non si modifica, perché è la chiave con cui si riconoscono i file successivi; per lo stesso motivo una riga di transcodifica non va eliminata: l'importazione successiva la ricreerebbe vuota.

Un collegamento vale per tutte le righe e per tutti i file con quel nome, ma le lezioni già create cambiano solo elaborando di nuovo il file. Lo stesso collegamento si può fare dalla scheda di una riga di **Righe File Orario**, scegliendo **Docente**, **Materia** o **Progetto**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "File già importato:" seguito da un numero | Lo stesso contenuto è già stato importato con quel numero. | Non serve importarlo di nuovo: se volete rielaborarlo usate **Elabora File**. |
| "Elaborazione completata, ma alcune righe non sono state importate per intero:" | Alcune righe hanno classe, materia o docente non collegati. Segue l'elenco e "Completare le transcodifiche Untis (Progetti, Materie, Docenti) ed elaborare di nuovo il file." | Completate i collegamenti e premete **Elabora File**. |
| "Durata lezione non valida." | Il file contiene una lezione più lunga di 60 minuti: il file non viene elaborato. | Correggete l'esportazione da Untis. |
| "La sede risulta chiusa per ..." / "L'aula risulta inagibile per ..." | Una lezione cade in un giorno di chiusura o in un'aula inagibile: il file si ferma. | Correggete l'orario in Untis o la chiusura in Gesty, poi elaborate di nuovo. |
| "La riga non ha una materia Untis: non c'e' niente da collegare." (o "un docente Untis", "una classe Untis o un anno formativo") | Dalla riga del file avete scelto un valore che nel file è vuoto. | Non c'è nulla da collegare per quella riga. |

## Casi particolari

- Una riga di una classe senza progetto non diventa lezione; con materia o docente non collegati diventa una lezione senza materia o senza docente.
- Una lezione comune a più classi arriva da Untis con un solo codice e diventa una lezione del solo progetto collegato a quel codice: le altre classi non la ricevono.
- Se l'elaborazione fallisce, il file resta nell'elenco senza righe: si riprova con **Elabora File** dopo aver tolto la causa.
- Cancellare un file dall'elenco cancella le sue righe ma non le lezioni create.

## Vedi anche

- **Calendario Corsi**, per controllare e correggere le lezioni importate.
- "Comandi comuni degli elenchi", "Comandi comuni della scheda".
