# Abitare - Sostegno

In **Abitare - Sostegno** si gestiscono le richieste di contributo per l'affitto: chi la presenta (l'inquilino), chi affitta (il proprietario), il contratto, i documenti, i controlli, l'importo concesso e i pagamenti. Ogni contributo viene pagato a valere su un **finanziamento** dell'ente (un fondo con un importo massimo); il programma controlla che il finanziamento non si esaurisca. La usa di solito chi segue il servizio abitare; le tabelle in fondo all'albero le prepara chi organizza il servizio.

I dati sono personali e in parte sensibili (reddito ISEE, coordinate bancarie): lavorate solo sulle pratiche di cui vi occupate.

## Dove si trova

Scheda **Servizi alla Persona** del menu principale, gruppo **Abitare**, pulsante **Abitare - Sostegno**.

## Come si lavora

1. Aprite **Abitare - Sostegno**: la voce **Elenco Richieste** mostra le richieste dell'anno corrente. In alto, nella barra dell'elenco, ci sono i filtri **Anno** e **Comune**.
2. Per registrare una richiesta premete **Inserisci** nella barra dell'elenco: si apre la finestra "Abitare - Richiesta Sostegno" (vedete sotto). La finestra si apre in sola consultazione, senza record: premete il **+** (**Inserisci**) della barra della scheda per iniziare la richiesta, compilate le pagine, poi confermate con **Ok**.
3. Nella pagina **Richiesta** compilate i dati dell'inquilino e, se serve, del proprietario; i pulsanti **Scheda Inquilino** e **Scheda Proprietario**, nella barra della scheda, aprono la loro scheda anagrafica.
4. Allegate i documenti dalla pagina **Allegati**.
5. Per concedere il contributo scegliete il **Finanziamento** e indicate l'**Importo contributo** (pagina **Stato**): il programma rifiuta la richiesta se il finanziamento non ha più disponibilità.
6. Quando pagate, registrate la liquidazione dalla pagina **Liquidazioni** della richiesta (descrizione, importo, data).
7. Per controllare il quadro economico aprite **Finanziamenti**: mostra importo, impegnato, liquidato, residuo e barre di avanzamento.

![Il percorso di una richiesta di contributo](../immagini/AbitareSostegno/AbitareSostegno-d1.png?larghezza=453)

## Come è fatta la schermata

![Schermata iniziale](../immagini/AbitareSostegno/AbitareSostegno-01.png)

A sinistra c'è l'albero delle voci. La barra in alto ha i pulsanti **Stampa**, **Aggiorna**, **Sistema**, l'aiuto e **Chiudi**; chi è amministratore vede in più, a sinistra, **Download Allegati**.

| Gruppo | Voce | Che cosa contiene |
|---|---|---|
| (senza gruppo) | **Elenco Richieste** | Tutte le richieste. Sotto l'elenco compare la parte della voce che scegliete nell'albero: **Allegati** o **Liquidazioni** della richiesta evidenziata |
| **Elenco Liquidazioni** | **Elenco Liquidazioni** | Tutti i pagamenti, con i dati della richiesta |
| **Finanziamenti** | **Finanziamenti** | I finanziamenti con importi e residui; sotto compare l'elenco dei pagamenti di quello evidenziato |
| **Anagrafiche** | **Inquilini** | Le persone che hanno presentato richiesta. Sotto: **Storico Richieste** e **Storico Liquidazioni** della persona evidenziata |
| **Anagrafiche** | **Proprietari** | I proprietari degli alloggi. Sotto: **Storico Richieste** e **Storico Liquidazioni** |
| (senza gruppo) | **File Import** | I file di richieste ricevuti (vedete "File Import") |
| **Tabelle** | **Comuni** | I comuni abilitati al servizio |
| **Tabelle** | **Enti Finanziatori** | Gli enti che finanziano; sotto l'elenco, **Fondi** |

Nell'albero **Allegati**, **Liquidazioni**, **Storico Richieste**, **Storico Liquidazioni** e **Fondi** sono figli di un'altra voce: cliccandoli si vede la stessa schermata con la parte sottostante cambiata.

I filtri della barra, con il valore che hanno all'apertura:

| Voce | Filtri |
|---|---|
| **Elenco Richieste** | **Anno** (anno corrente) e **Comune** (Tutti) |
| **Elenco Liquidazioni** | **Mese** (mese corrente), **Anno** (anno corrente) e **Comune** (Tutti) |
| **Inquilini** | Solo **Comune** (Tutti) |

Su **Elenco Richieste** non c'è il filtro per mese.

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda".

## Elenco Richieste

![Elenco delle richieste](../immagini/AbitareSostegno/AbitareSostegno-02.png)

L'elenco mostra tutti i dati della richiesta, di inquilino e proprietario compresi (circa duecento colonne, i cui titoli derivano dai nomi dei campi). Le prime sono **Id Richiesta Sostegno**, **Data Registrazione**, **Anno Richiesta**, **Mese Richiesta**, **Protocollo**, **Residenza Belfiore**, **Comune**, **Id Inquilino**, **Inquilino Titolo Formale**, **Inquilino Cognome**. Conviene ordinare e filtrare con i comandi comuni.

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Download Allegati** | Scarica sul computer gli allegati delle richieste dal sito dove i cittadini li hanno caricati, uno dopo l'altro, con una finestra di avanzamento che si può interrompere. Gli allegati che non si riescono a scaricare vengono annotati in un file di registro accanto al programma. | Nessuna | Solo agli utenti amministratori: per gli altri il pulsante non compare |

⚠️ Il pulsante scarica i documenti di tutte le richieste: può richiedere tempo e occupare spazio.

Modificare una richiesta dall'elenco o dallo **Storico Richieste** di un inquilino o di un proprietario apre la stessa finestra della richiesta. Chiusa la finestra con **Ok**, l'elenco si aggiorna da solo e, per una richiesta nuova, si posiziona su di essa.

## La finestra "Abitare - Richiesta Sostegno"

![Finestra della richiesta, pagina Richiesta](../immagini/AbitareSostegno/AbitareSostegno-03.png)

Si apre a parte, con **Ok** e **Annulla**. In alto ha otto linguette: **Richiesta**, **Contratto**, **Conti Correnti**, **Allegati**, **Stato**, **Liquidazioni**, **Storico Richieste** e **Storico Liquidazioni**.

| Pagina | Che cosa contiene |
|---|---|
| **Richiesta** | Pagina lunga, che scorre: dati dell'inquilino e del proprietario (nominativo, codice fiscale, recapiti, residenza e così via) e testo della richiesta. Qui stanno i pulsanti **Scheda Inquilino** e **Scheda Proprietario** |
| **Contratto** | Tipo di contratto di locazione, date, estremi, copie del contratto |
| **Conti Correnti** | IBAN e fino a cinque intestatari del conto, ciascuno con cognome, nome, codice fiscale e comune |
| **Allegati** | In alto i controlli sulla documentazione (completezza documentale con nota, controllo ISEE, valore ISEE); sotto l'elenco degli allegati e il visualizzatore **Importa File** |
| **Stato** | Data di registrazione, anno e mese della richiesta, controlli (comunicazione di esito, Agenzia delle Entrate, anagrafe, ISEE, completezza documentale), dichiarazioni, impegni, esito, valore ISEE, canone mensile, **Importo Contributo**, **Id Finanziamento Sostegno**, **Importo Liquidato** (sola lettura) e note |
| **Liquidazioni** | I pagamenti della richiesta |
| **Storico Richieste**, **Storico Liquidazioni** | Le altre richieste e gli altri pagamenti dell'inquilino |

![Pagina Stato](../immagini/AbitareSostegno/AbitareSostegno-11.png)

L'anno e il mese della richiesta non si scrivono: li ricava il programma dalla data di registrazione, che si propone con la data di oggi.

![Pagina Allegati](../immagini/AbitareSostegno/AbitareSostegno-04.png)

| Pulsante | Cosa fa | Scorciatoia | Quando è disponibile |
|---|---|---|---|
| **Scheda Inquilino** | Apre la scheda anagrafica dell'inquilino collegato alla richiesta (titolo "Scheda Inquilino": foto, autorizzazioni, nominativo, contatti). | Nessuna | Nella pagina **Richiesta** |
| **Scheda Proprietario** | Apre la scheda anagrafica del proprietario. | Nessuna | Nella pagina **Richiesta** |

![Scheda Inquilino](../immagini/AbitareSostegno/AbitareSostegno-05.png)

Campi obbligatori e rifiuti, come li ha dati il programma:

- Per salvare la richiesta serve la città di residenza dell'inquilino. Se manca compare "Richiesta: i campi seguenti devono avere un valore:" seguito dal nome del campo.
- Il codice fiscale di inquilino e proprietario viene controllato quando si esce dal campo: se non è valido compare "Codice fiscale non valido: " seguito dal codice scritto.
- Inserendo un inquilino dall'elenco **Inquilini** sono obbligatori codice fiscale, cognome, nome, telefono e il comune di residenza (codice Belfiore): se manca, il messaggio è del tipo "Valore non valido per il campo ... valore "*** null ***"", con il nome tecnico del campo.
- Indicando il finanziamento, il programma controlla che il residuo basti per il contributo; altrimenti rifiuta con "Importo residuo finanziamento insufficiente." seguito dai dati del finanziamento (importo, impegnato, residuo) e dal contributo richiesto.
- Un allegato di un tipo che richiede la scadenza (per esempio la carta d'identità) va completato con la data di scadenza del documento: il rifiuto previsto è "Indicare la data di scadenza del documento (tipo)." (vedete "Se qualcosa non va").

Cose da sapere sulla richiesta:

- Inquilino e proprietario vivono nell'**anagrafe unica** del programma. Salvando la richiesta, i loro dati vengono scritti in quell'anagrafe: se la persona c'è già (stesso codice fiscale), i dati si aggiornano e valgono anche negli altri moduli, senza creare un doppione.
- **Importo liquidato** e **Importo contributo** non sono la stessa cosa: il primo è la somma dei pagamenti, il secondo è quanto concesso.

## Elenco Liquidazioni e liquidazioni di una richiesta

![Scheda della liquidazione](../immagini/AbitareSostegno/AbitareSostegno-06.png)

La scheda del pagamento ha: **Id Liquidazione Sostegno**, **Id Finanziamento Sostegno**, **Desc Pagamento**, **Importo**, **Data Pagamento**, **Annullato** e **Note Pagamento**; sotto, in sola lettura, i dati della richiesta.

Il programma controlla i pagamenti **non annullati**, quando li inserite e quando ne cambiate la richiesta, il finanziamento, la data, l'importo o lo stato di annullamento. Un pagamento con la casella **Annullato** accesa viene salvato senza controlli e non conta nel liquidato. Per un pagamento valido il programma rifiuta con:

| Rifiuto | Quando |
|---|---|
| "Data pagamento non congrua con il periodo di validità del finanziamento." | La data non cade fra **Valido dal** e **Valido al** del finanziamento |
| "Importo del contributo diverso dall'importo liquidato." | L'importo del pagamento è diverso dal contributo concesso alla richiesta |
| "Importo residuo del finanziamento insufficiente." | Il liquidato complessivo del finanziamento, con questo pagamento, supererebbe l'importo del finanziamento |

Ciascun rifiuto riporta in fondo i dati del pagamento. Il pagamento deve quindi essere pari al contributo concesso: non sono previsti pagamenti parziali, e la richiesta si liquida con un unico pagamento a saldo. Il terzo controllo confronta la somma dei pagamenti non annullati con l'importo del finanziamento, non con l'impegnato, che comprende già il contributo di questa richiesta.

⚠️ Il controllo vale per i pagamenti nuovi o modificati: quelli già salvati in precedenza non vengono ricontrollati.

Da **Elenco Liquidazioni** il pulsante **Inserisci** c'è, ma la richiesta non si può scegliere e **Ok** si ferma con "Valore non valido per il campo ... valore "*** null ***"": i pagamenti si registrano dalla pagina **Liquidazioni** della richiesta.

## Finanziamenti

![Elenco dei finanziamenti](../immagini/AbitareSostegno/AbitareSostegno-07.png)

L'elenco mostra, tra l'altro, **Id**, **Desc**, **Ente finanziatore**, **Bando**, **Comune** e **Importo Finanziamento**; sotto compare l'elenco dei pagamenti del finanziamento evidenziato.

![Scheda del finanziamento](../immagini/AbitareSostegno/AbitareSostegno-08.png)

La scheda contiene: **Id**, **Desc Finanziamento Sostegno**, **Ente finanziatore** (obbligatorio), **Ente erogante** e **Fondo** (in sola lettura: li ricava il programma dall'ente), **Bando**, **Belfiore** (comune), **Requisiti**, **Importo Finanziamento**, e, calcolati e non modificabili, **Impegnato**, **Residuo Preventivo**, **Liquidato**, **Residuo Consuntivo** con due percentuali a barra.

- **Impegnato** è la somma dei contributi concessi sulle richieste del finanziamento.
- **Liquidato** è la somma dei pagamenti non annullati.
- **Residuo Preventivo** è il finanziamento meno l'impegnato; **Residuo Consuntivo** è il finanziamento meno il liquidato.

Il periodo di validità del finanziamento, **Valido dal** e **Valido al**, è obbligatorio e si compila nella scheda (e si vede nell'elenco): un finanziamento nuovo si crea quindi da qui, e il periodo si corregge in modifica. Le date servono al controllo dei pagamenti, che devono cadere nel periodo.

## Inquilini e Proprietari

![Inquilini e Storico Richieste](../immagini/AbitareSostegno/AbitareSostegno-09.png)

Elencano le persone con i dati anagrafici e i recapiti; sotto, lo storico delle loro richieste e dei loro pagamenti. Da **Inquilini** si possono inserire, modificare ed eliminare persone: se il codice fiscale c'è già in anagrafe (per esempio è un proprietario) non si crea un doppione e i dati della persona esistente si aggiornano; se è già un inquilino compare "Violazione del vincolo di univocità PK_ABITARE_SOSTEGNO_INQUILINI" con i dati della persona. La finestra di inserimento è intitolata, per un errore del programma, "Richiesta Sostegno".

## File Import

Raccoglie i file con le richieste ricevute. Colonne: **Id Import File**, **Nome File**, **Data Ricezione**, **Data Elaborazione**, **File Originale**, **File Hash**, **Note**; sotto compaiono le **Righe Import**, che hanno la sola colonna **Id Import Riga**.

Nella scheda il numero di importazione si scrive a mano ed è obbligatorio; il **File Originale** è un campo di testo in cui si incolla il contenuto, non si allega un file. Il programma rifiuta lo stesso contenuto due volte: "File già importato: " seguito dal numero del primo file.

⚠️ Dalla schermata non c'è alcun pulsante per elaborare il file, e dopo il salvataggio le righe restano zero. La procedura di elaborazione esiste nel database ma nessun comando del programma la chiama, e per come è scritta crea solo righe con il numero e nessun dato. Non fate affidamento su questa voce: non produce richieste.

## Comuni ed Enti Finanziatori

- **Comuni**: colonne **Belfiore**, **Comune**, **Provincia**, **Cap**. Con **Inserisci** si sceglie il codice **Belfiore** da una tendina (obbligatorio); comune, provincia e cap si compilano da soli e sono in sola lettura. Sono i comuni proposti dal filtro **Comune** della barra.
- **Enti Finanziatori**: colonne **Ente finanziatore**, **Ente erogante**, **Fondo**. Ogni voce ha **Ente finanziatore** (testo, obbligatorio), **Ente erogante** e **Fondo**. Il fondo scelto deve appartenere all'ente erogante: altrimenti il programma rifiuta con "Il fondo scelto ha un ente finanziatore diverso da quello della voce."

![Enti Finanziatori e Fondi](../immagini/AbitareSostegno/AbitareSostegno-10.png)

  Sotto l'elenco, **Fondi** mostra il fondo dell'ente; nella sua barra si possono modificare, inserire ed eliminare fondi (la scheda ha solo il nome del fondo). ⚠️ Non si cambia l'ente di un fondo già usato da finanziamenti: "Il fondo ha finanziamenti collegati in Abitare o SIA: per cambiare l'ente finanziatore scollegarli prima."

## Se qualcosa non va

- Se **Elimina** su una richiesta che ha pagamenti collegati si ferma con "Valore non valido per il campo ... ID_INQUILINO, valore "*** null ***"", la richiesta non viene eliminata e il messaggio non spiega il motivo. Se vi serve eliminarla, rivolgetevi a chi cura il programma.
- Nella pagina **Allegati** di una richiesta il pulsante **Inserisci** non c'è più: il file si carica con **Importa File**, sotto l'elenco.
