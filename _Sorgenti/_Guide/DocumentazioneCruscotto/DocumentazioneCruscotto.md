# Cruscotto Documentale

Il **Cruscotto Documentale** dice in un colpo d'occhio quanti documenti dell'ente sono "in sospeso" nei quattro servizi documentali di Gesty: la firma elettronica, il protocollo, la conservazione a norma e la posta certificata (PEC). Per ogni servizio mostra un solo numero: i documenti la cui lavorazione nel servizio non è ancora conclusa. Non serve a lavorare sui singoli documenti, che si seguono nei registri dei servizi (vedete "Vedi anche"): serve a capire se qualcosa è rimasto fermo. Lo usa di solito chi coordina la gestione documentale dell'ente.

## Dove si trova

Scheda **Documentazione** del menu principale, gruppo **Cruscotto**, pulsante **Cruscotto Documentale**.

## Come si lavora

1. Aprite **Cruscotto Documentale**: la schermata mostra subito i quattro conteggi, calcolati al momento dell'apertura. Se compare il messaggio "Modulo in valutazione.", premete **OK** (vedete "Se il programma rifiuta").
2. Guardate la colonna **Pendenti**: un numero alto, o che non scende da un giorno all'altro, indica documenti fermi in quel servizio.
3. Premete **Aggiorna** nella barra superiore per rileggere i conteggi. Per limitare i conteggi a un ente, sceglietelo nel filtro **Ente** sopra l'elenco.
4. L'amministratore può premere **Verifica Pendenti** per interrogare i servizi esterni e aggiornare i numeri (vedete "Verifica Pendenti").
5. Per vedere quali sono i documenti fermi, aprite il registro del servizio con il numero più alto: **Registro Firma**, **Registro Protocollo**, **Registro Conservazione** o **Registro Messaggi**.

## Come è fatta la schermata

![Il Cruscotto Documentale: l'elenco dei quattro conteggi (Verifica Pendenti compare solo all'amministratore)](../immagini/DocumentazioneCruscotto/DocumentazioneCruscotto-01.png)

Il titolo della finestra è "Cruscotto Documentazione". A sinistra l'albero ha una sola voce, **Cruscotto**. Il contenuto sta in due schede, entrambe chiamate **Cruscotto**: la prima, che si apre per prima, è l'elenco di sola consultazione con due colonne, **Motore** e **Pendenti**; la seconda è il grafico.

![Il grafico "Documenti in sospeso"](../immagini/DocumentazioneCruscotto/DocumentazioneCruscotto-02.png)

Il grafico si intitola "Documenti in sospeso": una colonna per ogni servizio, con il valore scritto sopra, l'asse verticale intitolato "Documenti" e nessuna legenda. Sopra il grafico c'è una piccola barra con **Aggiorna**, il menu **Tipo** e tre pulsanti con le icone di una torta, di colonne e di una tabella; all'apertura è premuto quello a colonne.

Sopra l'elenco c'è il filtro **Ente**: scegliendo un ente i conteggi si restringono ai documenti di quell'ente, scegliendo "Tutti" si sommano tutti gli enti. L'elenco non ha **Inserisci**, **Modifica** ed **Elimina**: i numeri sono calcolati dal programma, non si scrivono. I nomi dei servizi compaiono in maiuscolo (FIRME, PROTOCOLLO, CONSERVAZIONE, PEC).

### Che cosa conta ogni riga

| Motore | Che cosa conta | Quando un documento esce dal conteggio |
|---|---|---|
| **FIRME** | Le richieste di firma "Inserita (in approvazione)", "Approvata" e "In firma (inviata)" | Quando la pratica diventa "Firmata", "Respinta" o "Scaduta" |
| **PROTOCOLLO** | Le registrazioni "Preparato (da protocollare)" e "In attesa (inviato)": pronte per partire, oppure inviate al sistema di protocollo che non ha ancora restituito il numero | Quando il numero arriva e la registrazione diventa "Protocollato" |
| **CONSERVAZIONE** | I pacchetti "Inserito", "Pacchetto generato", "Inviato" e "Accettato": in coda, pronti, versati al conservatore o accettati ma non ancora conservati | Quando il pacchetto diventa "Conservato" o "Rifiutato" |
| **PEC** | I messaggi "Inviata (in attesa ricevute)" e "Accettata dal gestore" | Quando il messaggio diventa "Consegnata", oppure va in errore |

Alcune precisazioni, perché i numeri non si leggano per più di quello che dicono:

- **PEC** conta i messaggi partiti e non ancora consegnati: quelli che aspettano l'accettazione e quelli già accettati dal gestore. Non conta quelli ancora "Preparata (non ancora inviata)" o "In coda / programmata".
- **CONSERVAZIONE** conta anche i pacchetti ancora da versare ("Inserito" e "Pacchetto generato") e quelli "Accettato". **Verifica Pendenti** chiede l'esito solo dei pacchetti "Inviato": un pacchetto "Accettato" resta nel conteggio anche dopo la verifica.
- **PROTOCOLLO** conta anche le registrazioni "Preparato (da protocollare)", non ancora inviate. **Verifica Pendenti** chiede il numero solo per quelle "In attesa (inviato)".
- I conteggi seguono il filtro **Ente**: con "Tutti" sommano tutti gli enti.
- Un servizio senza documenti in sospeso mostra 0.

## Verifica Pendenti

Nella barra dell'elenco dei conteggi c'è il pulsante **Verifica Pendenti**. È riservato all'amministratore: un operatore senza diritti di amministratore non lo vede. Interroga i servizi esterni per i documenti rimasti in sospeso: le ricevute della PEC, il sistema di protocollo e il conservatore. Le pratiche di firma non fanno parte di questa verifica: si aggiornano con **Aggiorna Stato** nella schermata **Contratti**.

Alla fine della verifica i conteggi e il grafico si rileggono da soli, senza premere **Aggiorna**. Ogni servizio viene interrogato anche se un altro risponde con un errore: gli errori si raccolgono e compaiono alla fine in un solo messaggio (vedete "Se il programma rifiuta"), mentre i servizi che hanno risposto bene sono comunque aggiornati.

Se un numero non scende da giorni nemmeno dopo la verifica, il passo utile è aprire il registro del servizio (**Registro Firma**, **Registro Protocollo**, **Registro Conservazione**, **Registro Messaggi**) e guardare i singoli documenti fermi e il motivo indicato.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Modulo in valutazione." | Il modulo Documentazione risulta in stato "In valutazione" nell'elenco dei moduli del programma. È un avviso, non un errore: la schermata si apre subito dopo | Premete **OK**. Compare a ogni apertura finché l'amministratore non porta il modulo ad "Attivo" con la voce **Attivazione Modulo** |
| "La verifica non e' riuscita per tutti i motori:" seguito da una riga per ogni servizio in errore | Durante **Verifica Pendenti** uno o più servizi (PEC, Protocollo, Conservazione) hanno risposto con un errore; gli altri sono stati verificati e i conteggi aggiornati | Leggete il motivo scritto accanto al nome del servizio; per risolverlo rivolgetevi a chi amministra il programma |

Non ci sono altri messaggi di rifiuto.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra **Reports** dedicata al gruppo "DocumentazioneCruscotto": se non contiene nessuna stampa, il pulsante **Anteprima** resta spento. Le stampe, se servono, vanno predisposte nel gruppo con quel nome. Nella barra della vista dell'elenco sono presenti **Excel** ed **Esporta**, come descritto in "Comandi comuni degli elenchi".

## Voci e comandi riservati

La schermata non richiede un permesso proprio: un operatore senza diritti di amministratore vede la voce di menu **Cruscotto Documentale** e la apre. Il pulsante **Verifica Pendenti** è invece visibile ed eseguibile solo dall'amministratore. Un amministratore può comunque nascondere la voce di menu a singoli utenti con le **Politiche Accessi**.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".
- **Registro Messaggi**: i messaggi PEC con le loro ricevute.
- **Registro Firma**, **Registro Protocollo**, **Registro Conservazione**: i documenti che il Cruscotto conta.
- **Firma Documenti**: da dove partono le richieste di firma.