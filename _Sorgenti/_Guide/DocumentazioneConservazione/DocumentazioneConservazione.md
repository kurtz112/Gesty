# Registro Conservazione

Il **Registro Conservazione** è l'elenco dei pacchetti di documenti mandati in conservazione sostitutiva, cioè all'archivio a norma che custodisce i documenti con valore legale. Per ogni pacchetto mostra in che stato è, quanti documenti contiene, quando è stato generato, inviato e accettato, e se il conservatore ha rifiutato qualcosa. Lo usa chi cura l'archivio dell'ente.

## Dove si trova

Scheda **Documentazione** del menu principale, gruppo **Motori Documentali**, pulsante **Registro Conservazione**. Se il modulo Documentazione risulta ancora "In valutazione", compare prima il messaggio "Modulo in valutazione.": premete **OK** e la schermata si apre. La finestra si intitola "Conservazione Sostitutiva".

## Come si lavora

1. Aprite **Registro Conservazione**: la voce **Pacchetti** elenca i pacchetti.
2. All'apertura l'elenco è già limitato al vostro ente di lavoro. Per vedere un altro ente, o tutti, cambiate il filtro **Ente**.
3. Leggete **Stato**: dice a che punto è il pacchetto (vedete "Gli stati di un pacchetto").
4. Per un pacchetto rifiutato o in errore leggete **Messaggio**; evidenziate il pacchetto e scegliete **Files** nell'albero per l'esito dei singoli documenti, con il motivo dello scarto.
5. Per chiedere al conservatore l'esito dei pacchetti inviati l'amministratore usa **Verifica Pendenti**: vedete "Verificare l'esito dei pacchetti inviati".

## Come è fatta la schermata

| Voce | Che cosa contiene |
|---|---|
| **Pacchetti** | I pacchetti di versamento |
| **Files** | I documenti del pacchetto evidenziato, con l'esito di ciascuno. Cambia con la riga evidenziata |

![Registro Conservazione: i pacchetti e, sotto, i documenti del pacchetto evidenziato (Verifica Pendenti compare solo all'amministratore)](../immagini/DocumentazioneConservazione/DocumentazioneConservazione-01.png)

Nella barra in alto a destra ci sono **Stampa**, **Aggiorna** e **Chiudi**. A sinistra c'è l'albero con **Pacchetti** e, sotto, **Files**; nella parte alta della finestra sta l'elenco dei pacchetti, la parte bassa mostra i documenti del pacchetto evidenziato e ha una barra propria.

Sopra **Pacchetti** c'è il filtro **Ente**. All'apertura è già posizionato sul vostro ente di lavoro e l'elenco mostra solo i suoi pacchetti; scegliendo "Tutti" compaiono quelli di tutti gli enti. Ogni riga ha in testa una casella di selezione, utile per **Excel** ed **Esporta**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

Come in **Registro Firma** e in **Registro Protocollo**, anche questi due elenchi sono di sola consultazione: nelle barre di **Pacchetti** e di **Files** restano le frecce di spostamento e **Aggiorna** (più **Verifica Pendenti** in **Pacchetti**, per l'amministratore), e non ci sono **Modifica**, **Inserisci**, **Elimina** né **Duplica**. Stato, esiti e numeri li scrive il programma in base alle risposte del conservatore e servono a dimostrare che cosa è stato conservato: non si correggono a mano.

## Pacchetti

I titoli delle colonne sono scritti con le maiuscole e gli spazi ("Id Conservazione Pacchetto"); sono 17 e le ultime si leggono scorrendo verso destra.

| Colonna | Che cosa dice |
|---|---|
| **Id Conservazione Pacchetto**, **Id Tenant** | Numero del pacchetto e dell'ente |
| **Fornitore** | Il conservatore usato, scritto con il suo codice (per esempio "NESSUNO") |
| **Obj Class** | La famiglia dei documenti del pacchetto (per esempio fatture, contratti) |
| **Stato**, **Stato Esterno** | Lo stato del pacchetto, scritto a parole, e lo stato dato dal conservatore |
| **Cod Classe Documentale** | La classe documentale con cui sono conservati |
| **Numero Documenti**, **Numero Pagine** | Quanto contiene il pacchetto; valgono 0 se non sono compilati |
| **Id Object File Pacchetto** | Numero del file del pacchetto generato |
| **Id Object File Rapporto** | Numero del rapporto di versamento rilasciato dal conservatore, compilato a conservazione avvenuta |
| **Data Generazione**, **Data Invio**, **Data Esito** | Quando il pacchetto è stato generato, inviato e quando è arrivato l'esito |
| **Messaggio**, **Tentativi** | L'ultimo errore e quanti tentativi |
| **Generazione Automatica** | Spunta: il pacchetto è stato preparato dal programma in automatico |

### Gli stati di un pacchetto

| Stato | Che cosa vuol dire |
|---|---|
| "Inserito" | Il pacchetto esiste, i documenti sono stati scelti |
| "Pacchetto generato" | Il file da versare è stato preparato |
| "Inviato" | Il pacchetto è presso il conservatore, che non ha ancora risposto |
| "Accettato" | Il conservatore ha accettato il pacchetto |
| "Rifiutato" | Il conservatore l'ha rifiutato: il motivo è in **Messaggio** |
| "Conservato" | La conservazione è completata e il rapporto di versamento è stato scaricato |
| "Annullato" | Il pacchetto non vale più |

## Files

Nella parte bassa della finestra (scegliendo **Files** nell'albero) compaiono i documenti del pacchetto evidenziato, con questi dati: **Id Object File** (numero del documento), **Esito** ("Accettato", "Scartato" o "In elaborazione/pendente"), **Motivo Scarto**, **Id Documento Esterno** (come il conservatore conosce il documento), **Sha256** (l'impronta del file, con cui il conservatore verifica che non sia stato alterato) e **Data Esito**. Le intestazioni sono ricavate dal nome dei campi. Anche questo elenco è di sola consultazione. Per un pacchetto senza documenti compare "<nessun dato da visualizzare>".

## Verificare l'esito dei pacchetti inviati

**Verifica Pendenti** chiede al conservatore l'esito di tutti i pacchetti "Inviato" dell'ente di lavoro e li porta in "Accettato", "Rifiutato" o "Conservato", scrivendo l'esito di ogni documento. Quelli su cui il conservatore non ha ancora deciso restano "Inviato" e si riprovano alla volta successiva. Alla fine l'elenco si ricarica. Se per l'ente non è configurato nessun conservatore compare "Nessun conservatore configurato per l'ente".

Il pulsante **Verifica Pendenti** sta nella barra dell'elenco **Pacchetti**, non in quella superiore. È riservato all'amministratore: un operatore senza diritti di amministratore non lo vede.

I pacchetti nascono e vengono inviati da altre funzioni del programma.

![Gli stati di un pacchetto, dalla preparazione all'esito del conservatore](../immagini/DocumentazioneConservazione/DocumentazioneConservazione-d1.png?larghezza=491)

## Se il programma rifiuta

Il messaggio "Nessun conservatore configurato per l'ente" significa che nessun conservatore è attivo per l'ente: rivolgetevi a chi amministra il programma.

Pacchetti e documenti dei pacchetti non si possono eliminare da questa schermata.

## Stampe ed esportazioni

**Stampa** della barra superiore apre la finestra "Reports" con le stampe predisposte per questa schermata (la cartella del gruppo "DocumentazioneConservazione"); se la cartella è vuota, per il vostro ente non ne sono state predisposte e **Anteprima** resta spenta. Gli elenchi si esportano con **Excel** ed **Esporta** del menu del tasto destro ("Comandi comuni degli elenchi").

## Voci e comandi riservati

Nessuna voce richiede un permesso proprio; il pulsante **Verifica Pendenti** è invece visibile ed eseguibile solo dall'amministratore. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Registro Firma** e **Registro Protocollo**, le altre schermate di **Motori Documentali**.
