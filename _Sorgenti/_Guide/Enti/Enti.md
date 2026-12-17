# Enti Formativi

In **Enti Formativi** si tengono i dati dell'ente, o degli enti, che usano Gesty: ragione sociale, sede legale, sedi operative con i loro indirizzi nel tempo, legali rappresentanti, direttori e responsabili, carta intestata e modelli dei documenti, anni formativi e collegamento al SIUF. Sono dati che cambiano di rado ma finiscono su contratti, attestati, stampe e trasmissioni: un errore qui si ripete su ogni documento. La usa di solito chi amministra il programma o la segreteria di direzione.

## Dove si trova

Scheda **Enti e Progetti** del menu principale, gruppo **Anagrafiche**, pulsante **Enti Formativi**.

## Come si lavora

1. Selezionate l'ente nella voce **Enti Formativi** e premete **Modifica** per correggere ragione sociale, sede legale, contatti o dati INAIL. Ogni modifica dei dati principali resta nello storico **Elenco Variazioni**.
2. Per aprire una sede premete **Inserisci** in **Sedi**, salvate, poi scrivete l'indirizzo nel periodo aperto dell'elenco **Indirizzi** (vedete "Sedi").
3. Quando cambia una persona con un incarico (legale rappresentante, direttore, responsabile della protezione dei dati, responsabile dei progetti formativi), chiudete l'incarico in corso con la **Data Fine Incarico** e inserite la persona nuova con la sua **Data Inizio Incarico**, il giorno dopo la fine del precedente.
4. Quando cambia il logo o il timbro, aggiungete un nuovo **Format** sotto la **Carta Intestata**: il programma chiude da solo il format in vigore.

## Come è fatta la schermata

A sinistra c'è l'albero delle voci. In alto l'elenco degli enti; la voce scelta nell'albero compare nella metà bassa della schermata.

![La schermata Enti Formativi con le sedi dell'ente evidenziato](../immagini/Enti/Enti-01.png)

| Voce | Che cosa contiene |
|---|---|
| **Enti Formativi** | Gli enti. A destra dell'elenco, la scheda **Elenco Variazioni** con lo storico dei dati dell'ente evidenziato e, accanto, la scheda **Confronto versioni** |
| **Sedi** | Le sedi dell'ente evidenziato. A destra, le schede **Giorni Chiusura** e **Indirizzi** della sede evidenziata |
| **Legali Rappresentanti**, **Direttori**, **Data Protection Officer**, **Responsabili Progetti Formativi** | Le persone con un incarico nell'ente, ognuna con il suo periodo |
| **Carta Intestata** | I tipi di carta intestata dell'ente. A destra, **Format**: i periodi di validità di logo e timbro |
| **Template** | I modelli dei contratti |
| **Anni Formativi**, **Anni Esercizio** | Gli anni formativi e gli esercizi dell'ente |
| **Cooperazione Applicativa** | I parametri di collegamento al SIUF |
| **Responsabili Tirocini** | Le persone che firmano i documenti dei tirocini, per tutti gli enti |

Le voci da **Sedi** a **Cooperazione Applicativa** stanno rientrate sotto **Enti Formativi** nell'albero e dipendono dall'ente evidenziato; **Responsabili Tirocini** sta al primo livello.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Enti Formativi

L'elenco mostra numero, sigla (**Ente**), denominazioni, sede legale, codice fiscale, partita IVA, assicurazione, contatti e dati INAIL. Le righe non si modificano direttamente nella tabella: si apre la scheda.

Nella scheda sono obbligatori **Ente**, **Denominazione Ente**, **Denominazione Ente Estesa**, l'indirizzo completo della sede legale (**Sede Legale Indirizzo**, **Sede Legale Cap**, **Sede Legale Citta**, **Sede Legale Provincia**), **Codice Fiscale**, **Partita Iva** e **Foro Competente**.

![La scheda di un ente nuovo](../immagini/Enti/Enti-02.png)

- **Sede Legale** è l'indirizzo completo composto dal programma con i quattro campi della sede legale.
- I campi **Link Informativa Sicurezza** e **Quest ...** (testo e indirizzo) contengono i collegamenti all'informativa sulla sicurezza e ai questionari per corsi, percorsi per persone con disabilità e servizi al lavoro. **Quest Raggruppamento Default** è il raggruppamento di questionari proposto.
- **Accreditamento** e **Id Operatore RL** sono codici dell'ente presso la Regione.
- Se l'ente è anche un soggetto della contabilità, le modifiche si riportano da sole sull'anagrafica contabile.

### Elenco Variazioni

Ogni volta che cambiate denominazioni, sede legale, codice fiscale, partita IVA, telefono, indirizzi di posta, sito o collegamenti, il programma chiude la versione precedente al giorno prima e ne registra una nuova, valida fino al 31.12.9999. L'elenco mostra le versioni dalla più recente, con la **Data Fine Validita**; la versione aperta è quella in vigore. Dopo **Ok** l'elenco non si aggiorna da solo: premete **Aggiorna**.

La prima versione nasce già alla creazione dell'ente, valida fino al 31.12.9999.

La scheda **Confronto versioni**, intitolata "Versioni a confronto" e posta accanto a **Elenco Variazioni**, affianca le versioni in colonna ed evidenzia in giallo i valori cambiati.

![Confronto delle versioni di un ente di prova](../immagini/Enti/Enti-03.png)

## Sedi

L'elenco mostra **Sede**, **Attiva**, **Denominazione**, **Indirizzo**, **Citta**, **Telefono**, **E Mail** e i contatti del responsabile, prima le sedi attive.

- **Sede** e **Sigla Sede** sono obbligatorie; il nome della sede non può ripetersi, nemmeno fra enti diversi. Il numero della sede lo assegna il programma.
- **Attiva** spenta indica una sede chiusa: resta consultabile con tutto il suo storico.
- **Indirizzo**, **Cap**, **Citta**, **Provincia** e **Accreditamento** non si scrivono qui: vengono dal periodo di **Indirizzi** valido oggi. **Indirizzo Completo** lo compone il programma ed è in sola lettura.
- Alla creazione **Attiva** è spuntata e **Telefono** è proposto quello dell'ente.
- **Id Responsabile** è la persona responsabile della sede, con i suoi recapiti.
- **Gg Limite Prenotazione Aule** è il numero massimo di giorni in anticipo con cui si prenota un'aula della sede, quando l'aula non ha un limite suo. Il valore iniziale è 999, cioè nessun limite pratico.
- Una sede nuova viene abilitata da sola per il gruppo di utenti predefinito ("__Default"), ma solo se quel gruppo esiste nella gestione utenti.

![La scheda di una sede nuova](../immagini/Enti/Enti-04.png)

### Indirizzi

Lo storico degli indirizzi della sede, dal più recente: **Valido Dal**, **Valido Fino Al**, **Indirizzo**, **Citta**, **Accreditamento**. Alla creazione della sede nasce un periodo aperto vuoto, da 30/12/1899 a 31/12/9999: modificatelo per scrivere l'indirizzo.

Per un cambio d'indirizzo:

1. Inserite un periodo con il vecchio indirizzo e, in **Valido Fino Al**, l'ultimo giorno in cui valeva.
2. Modificate il periodo aperto con il nuovo indirizzo.

**Valido Dal** non si scrive mai: il programma lo ricalcola come giorno dopo la fine del periodo precedente, così fra un periodo e l'altro non restano buchi. Il periodo aperto non si può eliminare né chiudere. Il primo periodo dello storico parte sempre dal 30/12/1899.

![Una sede di prova con due periodi di indirizzo](../immagini/Enti/Enti-05.png)

### Giorni Chiusura

I giorni in cui la sede è chiusa: **Data Chiusura** e **Motivo Chiusura** obbligatori, spunta **Festivo**, **Note**. Una data compare una sola volta per sede. Servono alla prenotazione delle aule, che salta i giorni di chiusura quando genera le prenotazioni di un periodo.

## Persone con un incarico

**Legali Rappresentanti**, **Direttori**, **Data Protection Officer** e **Responsabili Progetti Formativi** funzionano allo stesso modo: ogni riga è una persona con **Data Inizio Incarico** e **Data Fine Incarico**, e in ogni momento, per ciascun incarico, ci deve essere una sola persona. La data di fine non può precedere quella di inizio (per il responsabile della protezione dei dati deve seguirla).

Il programma rifiuta un incarico che si sovrappone, anche solo in parte, a un altro dello stesso tipo nello stesso ente, e anche quello che tocca lo stesso giorno: se un incarico finisce il 31 agosto, il successivo comincia il 1° settembre. Così le stampe trovano sempre una sola persona in carica alla data del documento.

- **Legali Rappresentanti**: la scheda chiede **Legale rappresentante** (il nome come compare sui documenti), **Incarico dal** e **al**, **Cognome**, **Nome**, **Luogo** e **Data di nascita**, **Codice fiscale**, **Telefono**, **E-mail** e **Immagine della firma**, la firma che il programma stampa sui documenti. L'identificativo lo assegna il programma e non compare.
- **Direttori**: **Id Direttore**, scelto dall'elenco del personale, e **Direttore** obbligatori.
- **Data Protection Officer**: nome, domicilio, telefono e posta tutti obbligatori. Nella scheda di un DPO nuovo l'**Id** mostra -1, in sola lettura: il numero vero lo assegna il programma al salvataggio.
- **Responsabili Progetti Formativi**: la persona si sceglie fra le anagrafiche; **Qualifica** facoltativa.

![La scheda di un legale rappresentante nuovo](../immagini/Enti/Enti-06.png)

## Carta Intestata e Format

![Due carte intestate di prova con i loro format](../immagini/Enti/Enti-07.png)

**Carta Intestata** elenca i tipi di carta intestata dell'ente: **Tipo Carta Intestata**, **Desc Tipo Carta Intestata** e **Firma In Qualita Di** obbligatori; le spunte **Carta Intestata Default**, **Stampa Percorsi Ddif** e **Stampa Codice Etico**. Una sola carta intestata per ente è quella predefinita: spuntando **Carta Intestata Default** su una, il programma la toglie alle altre.

**Format**, a destra della carta intestata, sono i periodi di validità della grafica: **Data Inizio Validita**, **Data Fine Validita**, **Logo Intestazione**, **Timbro** e **Logo Footer**. Con **Inserisci** il programma propone già il periodo:

| Situazione | Periodo proposto |
|---|---|
| Nessun format per quel tipo | Valido da sempre, fino al 31.12.9999 |
| Un format in vigore | Da oggi al 31.12.9999; salvando, il format in vigore viene chiuso a ieri (l'elenco **Format** lo mostra dopo **Aggiorna**) |
| Tutti i format già chiusi | Dal giorno dopo la fine dell'ultimo |

Due format dello stesso tipo non possono coprire lo stesso giorno.


## Template

I modelli dei contratti dell'ente: **Tipo Template** (Contratto Occasionale, Contratto Partita Iva, Contratto Azienda, Contratto Co.Co.Co., Contratto Fornitura, Incarico di Massima e altri), **Versione**, **Data Fine Validita**, **File Name** (il file del modello), tutti obbligatori; **Pdf Font Embedding** dice se incorporare i caratteri nel PDF prodotto (Nessun font, Font completi, Font subset).

## Anni Formativi e Anni Esercizio

**Anni Formativi**: gli anni formativi dell'ente, con **Anno Formativo** e **Denominazione Progetto**, il progetto degli interventi integrativi collegato.

**Anni Esercizio**: gli esercizi contabili dell'ente. Elenco e scheda mostrano **Anno di esercizio**, scelto fra gli anni della tabella generale degli anni di esercizio, **Apertura**, **Chiusura**, **Chiuso**, **Ultima stampa dei registri**, **Ultimo n. di registrazione** e **Note**. **Ultima stampa dei registri** e **Ultimo n. di registrazione** sono in sola lettura: li aggiorna il programma.

Due esercizi dello stesso ente non possono sovrapporsi: un esercizio che copre anche in parte il periodo di un altro è rifiutato con "Esiste un altro anno di esercizio nel periodo indicato per l'ente.".

## Cooperazione Applicativa

I parametri con cui Gesty si collega al SIUF per le trasmissioni: **Url**, **Identificativo Ente**, **Username**, **Code**, **Note**, con le spunte **Ambiente Test** (collegamento di prova) e **Attivo**. Attivando una configurazione, quella attiva dell'altro ambiente si spegne: il programma trasmette a un ambiente per volta.

⚠️ Questi parametri decidono dove vanno le trasmissioni al SIUF e contengono le credenziali dell'ente: cambiateli solo su indicazione di chi amministra il collegamento. Lasciando attiva la configurazione di prova, le trasmissioni vere non arrivano.

## Responsabili Tirocini

Le persone che firmano i documenti dei tirocini, per tutti gli enti: **Id Responsabile Tirocini**, **Nominativo**, **Immagine Firma**. Una persona entra qui da sola quando nella sua anagrafica del personale è indicata come responsabile dei tirocini: in questa voce non c'è **Inserisci**. Restano **Modifica**, per caricare l'**Immagine Firma**, ed **Elimina**.

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "Questa sede ha già un periodo con la stessa data di fine. Per cambiare indirizzo si aggiunge il periodo precedente, con la sua data di fine, e si aggiorna il periodo aperto (fine 31.12.9999)." | In **Indirizzi** state creando un secondo periodo con la stessa data di fine, di solito un secondo periodo aperto | Seguite i due passi di "Indirizzi" |
| "Lo storico degli indirizzi di una sede deve avere sempre il periodo aperto, con data di fine 31.12.9999." | State eliminando o chiudendo il periodo aperto | Lasciate il periodo aperto e correggetene l'indirizzo |
| "Esiste un altro legale rappresentante nel periodo indicato per l'ente selezionato." | Il periodo si sovrappone, anche in parte o per un solo giorno, a quello di un altro legale rappresentante dello stesso ente; il messaggio riporta anche l'ente e le date | Chiudete prima l'incarico in corso e fate cominciare il nuovo il giorno dopo |
| "Esiste un altro direttore nel periodo indicato per l'ente selezionato." | Come sopra, per il direttore | Come sopra |
| "Esiste un altro data protection officer nel periodo indicato per l'ente selezionato." | Come sopra, per il responsabile della protezione dei dati | Come sopra |
| "Esiste un altro responsabile progetti formativi nel periodo indicato per l'ente selezionato." | Come sopra, per il responsabile dei progetti formativi | Come sopra |
| "Il format in vigore inizia lo stesso giorno del nuovo o dopo: non si puo' chiudere il giorno prima. Indicare per il nuovo format una data di inizio successiva, oppure modificare il format in vigore." | Il nuovo format partirebbe prima del format in vigore | Spostate in avanti l'inizio del nuovo o correggete quello in vigore |
| "Esiste un altro format nel periodo indicato per l'ente/tipo carta selezionati." | Due format dello stesso tipo coprono lo stesso giorno | Correggete le date |
| "Esiste un altro anno di esercizio nel periodo indicato per l'ente." | L'esercizio si sovrappone, anche in parte, a un altro dello stesso ente | Correggete apertura o chiusura |
| "Violazione del vincolo di univocitÃ  UNQ1_ENTI_SEDI. Tentativo di inserire valori duplicati nella tabella Enti Sedi. Campo Sede. ..." | Esiste già una sede con lo stesso nome, anche in un altro ente | Scegliete un nome diverso |
| "Violazione del vincolo di univocitÃ  UNQ1_ENTI_SEDI_GIORNI_CHIUSURA ..." | La data di chiusura è già registrata per la sede | Correggete la riga esistente |

Nei messaggi sui valori duplicati la parola "univocitÃ " compare con l'accento errato: resta così finché non entra una correzione delle librerie del programma.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra delle stampe con la cartella **Enti**, oggi vuota: non ci sono stampe predisposte. Ogni elenco si esporta con **Excel** ed **Esporta** del menu del tasto destro.

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi: data la delicatezza di **Cooperazione Applicativa** e delle firme, è consigliabile farlo per chi non deve cambiarle.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Aule**, per il limite di prenotazione della singola aula e i giorni di chiusura.
- **Risorse**, dove si indica chi è responsabile dei tirocini.
