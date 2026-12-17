# Assistenti Sociali

In **Assistenti Sociali** si tiene l'elenco degli assistenti sociali con cui lavora l'ente e, per ciascuno, i comuni che segue. È un'anagrafica di appoggio: serve a sapere chi segue quale territorio. La usa di solito chi coordina i servizi alla persona.

## Dove si trova

Scheda **Servizi alla Persona** del menu principale, gruppo **Assistenti Sociali**, pulsante **Assistenti Sociali**.

## Come si lavora

1. Aprite **Assistenti Sociali**: compare l'elenco, in ordine di cognome e nome.
2. Per aggiungere una persona premete **Inserisci** (il **+** della barra dell'elenco) e compilate la scheda. Sono obbligatori **Cognome** e **Nome**; la scheda è lunga e scorre, perché riporta tutta l'anagrafica (titolo, recapiti, residenza, domicilio e così via). Confermate con **Ok**.
3. Per indicare i comuni che segue, evidenziate l'assistente e usate l'elenco **Comuni seguiti** sotto di lui: **Inserisci**, poi scegliete il **Belfiore** (il codice del comune) dalla tendina, che propone i comuni dell'anagrafica comuni; **Comune** e **Provincia** si compilano da soli e compaiono subito dopo **Ok**, senza premere **Aggiorna**: il programma rilegge la riga appena salvata.
4. Per correggere un dato usate **Modifica**; per togliere una persona **Elimina** (vedete "Cose da sapere").

## Come è fatta la schermata

![Schermata iniziale](../immagini/AssistentiSociali/AssistentiSociali-01.png)

A sinistra c'è l'albero, con la voce **Assistenti Sociali** e, sotto, **Comuni seguiti**. Sotto l'elenco compare **Comuni seguiti**, che cambia con l'assistente evidenziato.

| Elenco | Colonne mostrate |
|---|---|
| **Assistenti Sociali** | **Cognome**, **Nome**, **Codice fiscale**, **Telefono**, **E-mail**, **Comuni seguiti**, **Interno** |
| **Comuni seguiti** | **Codice**, **Comune**, **Prov.** |

La colonna **Comuni seguiti** dell'elenco principale riporta, in una sola cella, tutti i comuni dell'assistente separati da virgole (per esempio "ABANO TERME, MILANO"). **Interno** è una casella da spuntare, in sola lettura: indica se la persona risulta in forza all'ente con un inquadramento valido oggi.

![Assistenti con i comuni seguiti](../immagini/AssistentiSociali/AssistentiSociali-03.png)

Per i comandi uguali in tutto il programma vedete "Barra superiore", "Comandi comuni degli elenchi" e "Comandi comuni della scheda". Questa schermata non ha pulsanti propri.

![Scheda dell'assistente sociale](../immagini/AssistentiSociali/AssistentiSociali-02.png)

## Cose da sapere

- Chi inserite qui entra nell'**anagrafe unica** del programma, la stessa che usano gli altri moduli. Se la persona c'è già in anagrafe perché è registrata per un altro scopo (per esempio un inquilino di Abitare), il programma non crea un doppione: la riusa e le aggiorna i dati. Una correzione di telefono o indirizzo vale quindi anche negli altri moduli in cui la persona compare.
- Se lo stesso codice fiscale è già un assistente sociale, **Inserisci** si ferma con "Violazione del vincolo di univocità PK_ASSISTENTI_SOCIALI" e i dati della persona: per cambiarla usate **Modifica**.
- ⚠️ Eliminando un assistente dall'elenco si cancella il suo ruolo di assistente sociale. La persona resta in anagrafe se è usata in un altro modulo (personale, studenti, utenti dei servizi sociali, inquilini e proprietari di Abitare e così via); se non è usata altrove viene cancellata anche dall'anagrafe.
- ⚠️ Un assistente che ha comuni associati non si elimina: compare "Relazione violata tra le tabelle Assistenti Sociali Comuni e Assistenti Sociali". Eliminate prima i suoi comuni.
- Un assistente può seguire più comuni e un comune più assistenti: il programma non lo impedisce.
- Il campo **Interno** non si imposta qui: dipende dagli inquadramenti registrati nelle risorse dell'ente.

## Se qualcosa non va

- Se premendo **Ok** senza cognome o senza nome compare "Valore non valido per il campo ANAGRAFE.COGNOME, valore "*** null ***"" (o ANAGRAFE.NOME), scrivete il dato mancante.
- Se compare "Codice fiscale non valido: sono ammessi 16 caratteri fra lettere e cifre oppure 11 cifre.", con sotto cognome, nome e codice scritti, correggete il codice. Il programma controlla solo la forma: 16 caratteri fra lettere e cifre, oppure 11 cifre. Non ne verifica il carattere di controllo, quindi un codice di 16 caratteri sbagliato viene accettato: ricontrollatelo voi.
