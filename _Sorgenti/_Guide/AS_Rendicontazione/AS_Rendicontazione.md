# A.S. Rendicontazione

In **A.S. Rendicontazione** si caricano le ore svolte dagli educatori dell'assistenza scolastica. La cooperativa che fornisce gli educatori manda un file di testo con una riga per ogni prestazione (chi, per quale alunno o gruppo, quando, per quante ore); Gesty lo legge, collega ogni riga all'intervento giusto e scrive le ore nella parte economica dell'intervento. Qui si controlla anche che cosa non è stato riconosciuto e si insegna al programma come interpretare i nomi del file (transcodifica). La usa di solito chi cura la contabilità del servizio.

⚠️ Il file contiene i nomi di alunni minori: trattatelo come dato sensibile e non copiatelo fuori dalla rete dell'ente.

## Dove si trova

Menu principale, pulsante **A.S. Rendicontazione**, accanto a quello di **Assistenza Scolastica**. Il pulsante apre la finestra **A.S. Rendicontazione** (vedete la figura qui sotto).

![Schermata](../immagini/AS_Rendicontazione/AS_Rendicontazione-01.png)

Gli interventi a cui le ore vengono collegate si gestiscono in **Assistenza Scolastica**: le ore importate compaiono lì, nelle voci **Rendicontazioni** e nella linguetta **Parte Economica**.

## Come si lavora

1. Aprite **A.S. Rendicontazione**, voce **File Import**.
2. Premete **Importa File Rendicontazione** e scegliete il file ricevuto dalla cooperativa. Il programma lo carica, lo legge e lo elabora subito: l'elenco si posiziona sul file appena caricato.
3. Guardate le colonne **Comuni Non Validi**, **Educatori Non Validi**, **Tipi Intervento Non Validi** e **Utenti Non Validi**: contano le righe che il programma non ha saputo collegare.
4. Aprite le righe del file e filtrate con **Rendicontata** per trovare quelle non ancora trasformate in ore. Per ognuna guardate quale spunta "Non Valido" è accesa.
5. Correggete la causa nelle voci del gruppo **Transcodifica** (**Comuni**, **Educatori**, **Tipi Intervento**, **Utenti**): per esempio completate l'intervento a cui corrisponde un utente.
6. Tornate in **File Import**, evidenziate il file e premete **Elabora Rendicontazioni** per riprovare.
7. Controllate il risultato in **Riepilogo Rendicontazioni** e in **Stato Avanzamento**.

![Dall'importazione del file al controllo delle ore](../immagini/AS_Rendicontazione/AS_Rendicontazione-g17_1.png?larghezza=272)

## Come è fatta la schermata

A sinistra c'è l'albero delle voci. **Riepilogo Rendicontazioni** e **Stato Avanzamento** hanno due linguette ciascuno: **Riepilogo Rendicontazioni** e **Analisi Rendicontazioni**, **Analisi Stato Avanzamento** e **Riepilogo Stato Avanzamento** (vedete le due figure qui sotto).

![Schermata](../immagini/AS_Rendicontazione/AS_Rendicontazione-02.png)

![Schermata](../immagini/AS_Rendicontazione/AS_Rendicontazione-03.png)

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| | **File Import** | I file caricati. Sotto l'elenco compaiono le righe del file evidenziato (**Rendicontazioni**) |
| | **Riepilogo Rendicontazioni** | Tutte le ore registrate, con un riepilogo in tabella |
| | **Stato Avanzamento** | Ore e costi per comune, mese e tipo di ore (sola consultazione) |
| **Transcodifica** | **Comuni** | A quale comune corrisponde il nome scritto nel file |
| **Transcodifica** | **Educatori** | A quale educatore corrisponde il nome scritto nel file |
| **Transcodifica** | **Tipi Intervento** | A quale tipo di intervento corrisponde la parola scritta nel file |
| **Transcodifica** | **Utenti** | A quale intervento o gruppo corrisponde il nome dell'utente scritto nel file. Sotto l'elenco compare **Interventi**, con l'intervento collegato alla riga evidenziata (vedete la figura qui sotto) |

![Schermata](../immagini/AS_Rendicontazione/AS_Rendicontazione-06.png)

Sopra l'elenco delle righe del file ci sono i filtri **Rendicontata** e **Comune**; sopra **Riepilogo Rendicontazioni** ci sono **Comune**, **Mese** e **Anno Formativo**; sopra **Stato Avanzamento** ci sono **Mese**, **Anno Formativo**, **Tipo Intervento** e **Comune**; sopra **Utenti** (transcodifica) c'è **Rendicontata**. All'apertura **Rendicontata** e **Comune** sono su **Tutti**; in **Riepilogo Rendicontazioni** e in **Stato Avanzamento** **Mese** è il mese corrente, **Anno Formativo** l'anno formativo corrente (per esempio 2026/2027), **Comune** e **Tipo Intervento** su **Tutti**.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## File Import

Ogni riga è un file caricato: nome, data di ricezione, periodo coperto (**Dalla Data Prestazione**, **Alla Data Prestazione**), righe importate e righe elaborate, i quattro contatori dei "non validi", **Elaborazione Completata** e **Note**. Non si inserisce una riga a mano: **Inserisci** manca, i file entrano solo con il pulsante di importazione. La barra ha **Modifica**, **Elimina** e **Aggiorna**; sopra l'elenco c'è anche un pannello **Filtro** a condizioni (vedete la figura qui sotto). ⚠️ **Elimina** cancella il file e anche le ore che aveva generato: le ore spariscono da **Riepilogo Rendicontazioni**; usatelo solo se volete davvero annullare l'importazione.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Importa File Rendicontazione** | Apre la scelta del file. Il programma ne copia il contenuto nel database, lo divide in righe e lo elabora: crea le ore e aggiorna le parti economiche | Nessuna | Sempre, in **File Import** e in **Riepilogo Rendicontazioni** |
| **Elabora Rendicontazioni** | Chiede "Si desidera elaborare il file selezionato?" e rielabora il file evidenziato. Serve dopo aver corretto una transcodifica | Nessuna | Con un file evidenziato, in **File Import** e in **Riepilogo Rendicontazioni** |

Il file è di testo con le colonne separate da punto e virgola, una prestazione per riga: **Commessa**, **Albero**, **Utente**, **Codice Attività**, **Operatore** (l'educatore), data, **Prestazioni** (il tipo di ore), ora inizio, ora fine, ore totali. Le righe di intestazione (che cominciano con "COMMESSA") e quella dei totali (che comincia con punto e virgola) sono ignorate. Nell'**Albero** il comune e il tipo di intervento sono scritti come "/COMUNE/TIPO/..." (per esempio il primo pezzo è il comune e il secondo il tipo).

Il tipo di ore si riconosce da queste parole in **Prestazioni**: "Ore dirette", "Ore dirette in assenza di minore", "Ore indirette", "Ore formazione". Qualunque altra scritta ferma l'importazione: compare "Tipo prestazione non riconosciuta: ..." con la scritta trovata, il file non viene caricato e nessuna riga di quel file resta in elenco o produce ore. Anche "Ore dirette in assen" (troncata) è accettata come "Ore dirette in assenza di minore".

⚠️ Un file già caricato non si può caricare di nuovo (stesso contenuto): il programma lo rifiuta con "File già importato: <numero>". Un file diverso che contiene però una prestazione già registrata (stesso educatore, stessa data, stesso tipo di ore e stessa ora di inizio) fa fallire l'intera importazione: compare "Errore import rendicontazione." con l'elenco di albero, utente, operatore, data e ore della riga e, in fondo, l'errore del database "violation of PRIMARY or UNIQUE KEY constraint UNQ1_AS_INTERVENTI_RENDICONTAZIONI". Se il file contiene una riga già caricata e una riga nuova, non entra nemmeno la riga nuova: il file non compare in elenco e le ore già presenti restano quelle di prima. Per caricare solo le righe nuove, toglietele dal file prima di ricaricarlo. Elaborare di nuovo un file già elaborato tratta solo le righe che non hanno ancora prodotto ore: quelle già trasformate non si duplicano.

### Le righe del file

Sotto **File Import** l'elenco **Rendicontazioni** mostra le righe del file evidenziato, con **Rendicontata** (vero quando l'ora è stata creata) e quattro spunte di allarme: **Comune Non Valido**, **Tipo Intervento Non Valido**, **Educatore Non Valido**, **Utente Non Valido**. Ogni riga mostra anche quanto il programma ha riconosciuto: comune, tipo di intervento, tipo di ore, educatore e intervento o gruppo. È l'elenco da guardare per capire perché una riga non ha prodotto ore. Non si inseriscono né si eliminano righe; le spunte e i dati riconosciuti non si modificano a mano: si correggono dalla transcodifica e si rielabora.

## Riepilogo Rendicontazioni

Elenco di tutte le ore registrate, da qualunque origine, con comune, tipo di intervento, educatore, anno formativo, mese contabile, data, orari, tipo di ore e ore in centesimi (**Ore 100**) e in sessantesimi (**Ore 60**), più i dati originali del file. **Ore 100** sono ore decimali (1 ora e mezza = 1,50) e **Ore 60** sono ore e minuti scritti come ore.minuti (1 ora e mezza = 1,30; 1 ora e un quarto = 1,15; mezz'ora = 0,30): sono in sola lettura e si ricalcolano da sole. Per esempio, portando **Dalle Ore** da 08:00 a 08:30 su una prestazione 08:00-10:00, **Ore 100** passa da 2,00 a 1,50 e **Ore 60** da 2,00 a 1,30. La barra mostra anche **Inserisci** ed **Elimina**, ma le ore nascono dall'importazione: usateli solo se sapete cosa state facendo; si possono correggere **Dalle Ore**, **Alle Ore**, **Tipo Ore** e **Note** (la scheda è nella figura qui sotto). Sotto l'elenco c'è un riepilogo in tabella e, in fondo, i totali. Qui sono presenti anche i due pulsanti **Importa File Rendicontazione** e **Elabora Rendicontazioni**.

![Schermata](../immagini/AS_Rendicontazione/AS_Rendicontazione-07.png)

## Stato Avanzamento

Voce di sola consultazione: per ogni comune, mese e tipo di ore mostra costo orario, ore totali e costo totale, con i filtri **Mese**, **Anno Formativo**, **Tipo Intervento** e **Comune**, più una tabella riassuntiva con il totale. È la stessa voce che trovate in **Assistenza Scolastica**. La colonna **Ore dirette totali** è già la somma delle ore dirette e nel **Totale complessivo** non va sommata una seconda volta.

## Transcodifica

Il file della cooperativa usa i suoi nomi (un comune scritto in un modo, un educatore con cognome e nome, un utente identificato dal nome o dal codice dell'attività). La transcodifica insegna al programma che cosa significano; il programma ne scrive da solo molte durante l'elaborazione.

- **Comuni**: per ogni nome di comune del file, il comune corrispondente (**Belfiore**). Un nome senza comune accende **Comune Non Valido**.
- **Educatori**: per ogni nome di educatore del file, l'educatore della tabella **Educatori** di **Assistenza Scolastica**. Il nome deve coincidere.
- **Tipi Intervento**: per ogni parola del file, il tipo di intervento (**AS**, **AES**, **ADH**, **ADM**, **SAD**, "ADH QSFP", "ADM QSFP"). Se il tipo non è transcodificato l'elaborazione si ferma con "Tipo Intervento non transcodificato". La voce mostra un semplice elenco a due colonne, **Tipo Intervento Rend** (la parola del file) e **Tipo Intervento** (il tipo corrispondente), con i comandi **Modifica**, **Inserisci**, **Elimina** e **Aggiorna** (vedete la figura qui sotto).
- **Utenti**: per ogni utente del file (nome e **Codice Attività**, comune, anno e tipo di intervento), l'intervento o il gruppo a cui le ore vanno attribuite, con **Data Fine Validita** (fino a quando vale il collegamento). Il programma cerca prima un gruppo con quel codice o quel nome, poi una persona per codice fiscale e per nome, scegliendo solo interventi che non fanno parte di un gruppo; salva sempre il risultato, anche quando non trova nulla. Una riga senza **Interventi** collegato accende **Utente Non Valido**: collegatela voi scegliendo l'utente, il gruppo o l'intervento giusto, poi rielaborate il file. Il filtro **Rendicontata** separa gli utenti già collegati (la spunta compare quando sono valorizzati **Id Utente As** o **Id Gruppo As**) da quelli ancora da sistemare, che non hanno nessun intervento collegato (la scheda nella figura qui sotto).

![Schermata](../immagini/AS_Rendicontazione/AS_Rendicontazione-04.png)

![Schermata](../immagini/AS_Rendicontazione/AS_Rendicontazione-05.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "File già importato: ..." | Il file (stesso contenuto) è già in **File Import**; il numero indicato è quello del file esistente | Non ricaricatelo: cercate il file indicato |
| "Tipo Intervento non transcodificato" | Nel file c'è un tipo di intervento che il programma non conosce (il dettaglio dice "Tipo Intervento TreEffe: ..." con la parola del file) | Completate la voce **Tipi Intervento** e rielaborate |
| "Tipo prestazione non riconosciuta: ..." | La colonna **Prestazioni** contiene un testo diverso dai quattro previsti; il file non viene caricato | Chiedete alla cooperativa di correggere il file, oppure segnalatelo a chi amministra il programma |
| "Errore import." | Una riga del file non è nel formato atteso (campi mancanti, data o ora non valide); il dettaglio dice quale riga | Correggete il file e ricaricatelo |
| "Errore import rendicontazione." | Una riga si è fermata durante l'importazione; il dettaglio riporta albero, utente, operatore, data, orari e il motivo (per esempio la violazione dell'indice univoco quando la prestazione esiste già); l'intero file viene scartato | Correggete la causa indicata e ricaricate il file |
| "Errore determinazione intervento." | Il programma non è riuscito a ricavare l'intervento per un utente | Controllate la voce **Utenti** della transcodifica |
| "Si desidera elaborare il file selezionato?" | Conferma di **Elabora Rendicontazioni** | **Sì** per procedere |

## Stampe ed esportazioni

**Stampa** della barra superiore apre le stampe predisposte per **A.S. Rendicontazione**: se la cartella è vuota, per il vostro ente non ne sono state predisposte. Ogni elenco si esporta con **Excel** ed **Esporta**, come in "Comandi comuni degli elenchi".

## Voci e comandi riservati

Nessuna voce e nessun comando di questa schermata richiede un permesso proprio. Un amministratore può comunque nascondere voci e pulsanti a singoli utenti con le Politiche Accessi.

## Vedi anche

- "Barra superiore", "Comandi comuni degli elenchi", "Comandi comuni della scheda".
- **Assistenza Scolastica**, dove le ore importate compaiono negli interventi e nella parte economica.
