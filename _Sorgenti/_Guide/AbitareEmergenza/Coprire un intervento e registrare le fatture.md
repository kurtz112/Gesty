# Coprire un intervento e registrare le fatture

Con questa guida collegate un pronto intervento o un progetto ai finanziamenti che lo pagano e registrate le fatture ricevute, fino a vedere nell'elenco che l'intervento è coperto e fatturato. Vale per **Pronto Intervento** e per **Elenco Progetti** nella schermata **Abitare Emergenza**.

## Prima di cominciare

- Il finanziamento deve esistere in **Finanziamenti**, con importo, date e voce di **Enti Finanziatori**.
- L'intervento deve essere salvato, con le date e gli importi unitari: la copertura proposta dipende dal costo calcolato.
- Per la fattura serve il fornitore (struttura ricettiva o ente) già inserito nelle tabelle **Strutture Ricettive** o **Enti**.

## Coprire l'intervento

1. In **Pronto Intervento** o **Elenco Progetti** evidenziate l'intervento. Controllate **Residuo Da Coprire** e **Stato Copertura**: "RESIDUO DA COPRIRE" vuol dire che manca copertura.
2. Sotto l'elenco, nella voce **Coperture**, premete **Inserisci** (il **+**).
3. Scegliete il finanziamento in **Id Finanziamento Emergenza** (**Ente Finanziatore** è in sola lettura e si compila dopo il salvataggio). Il programma propone come importo il residuo ancora da coprire; nei progetti, per la prima copertura propone il costo dell'alloggio, per le successive il residuo (di norma un fondo paga l'alloggio e uno l'educativa).
4. Correggete l'**Importo Copertura** se un fondo paga solo una parte. Aggiungete eventuali **Note**.
5. Confermate con **Ok**, poi premete **Aggiorna** nell'elenco in alto: **Importo Copertura**, **%Copertura**, **Residuo Da Coprire** e **Stato Copertura** si aggiornano. Con coperture di 1.000 e 560 su un costo di 1.560 lo stato passa a "IMPORTI COPERTI".

Se il fondo non ha più capienza il programma rifiuta con "Residuo impegnabile insufficiente." (seguito da "Residuo", "Importo copertura", "Id Copertura" e "Id Finanziamento"): scegliete un altro fondo o riducete l'importo. Una copertura in più del costo porta lo stato a "COPERTURE IN ECCESSO": è ammesso, ma di solito segnala un errore di importo.

## Registrare una fattura

1. Evidenziate la copertura che paga la fattura. Sotto compare **Fatture**.
2. Premete **Inserisci**. In un pronto intervento il fornitore (**Id Fornitore Obj**) è già proposto: è la struttura ricettiva dell'intervento; nei progetti va scelto.
3. Compilate **Estremi Fattura**, **Data Fattura** e **Importo Fattura**. Fornitore ed estremi sono obbligatori: senza estremi il programma rifiuta con "Valore non valido per il campo ABITARE_EMERGENZA_FATTURE.ESTREMI_FATTURA, valore "*** null ***"".
4. Confermate con **Ok**, poi premete **Aggiorna** nell'elenco dell'intervento: **Importo Fatturato** e **Fatturato Alla Data** si aggiornano solo dopo (prima restano a 0,00).
5. Con la fattura evidenziata, nell'elenco **Allegati** premete **Importa File**, scegliete il documento (PDF, Word, Excel o immagine) e confermate la scheda **Allegati** con **Ok**. Se il tipo di allegato ha una scadenza il programma chiede la data: "Indicare la data di scadenza del documento (CARTA D'IDENTITA)." (tra parentesi il tipo scelto).

![Dalla copertura alla fattura allegata](../immagini/AbitareEmergenza/Coprire-un-intervento-e-registrare-le-fatture-d1.png?larghezza=604)

## Controllare

- **Fatturato Alla Data** conta le fatture fino a oggi; non c'è un filtro per cambiare la data.
- ⚠️ Nell'elenco dell'intervento, quando è tutto coperto (residuo zero), **Fatture Da Ricevere** mostra sempre 100,00 e **% Fatturato** resta vuota: non sono attendibili, controllate le fatture in **Riepilogo Fatture**. Nell'elenco **Finanziamenti** i due valori sono invece calcolati bene (impegnato meno fatturato, e fatturato in percentuale dell'impegnato).
- **Riepilogo Fatture** elenca tutte le fatture insieme; **Finanziamenti** mostra per ogni fondo quanto è impegnato e fatturato. Un fondo non si può ridurre sotto l'impegnato: il programma rifiuta con "Importo finanziamento insufficiente rispetto a impegnato."

## Casi particolari

- Una fattura fa parte di una sola copertura: se la spesa è divisa fra due fondi, registratela due volte con gli importi di ciascuno.
- Cancellare una copertura che ha già fatture è rifiutato: dopo "Elimino il record?" compare "Relazione violata tra le tabelle Abitare Emergenza Fatture e Abitare Emergenza Coperture ...". Eliminate prima le fatture; una fattura con allegati si elimina solo dopo gli allegati ("Impossibile eliminare: all'elemento sono ancora collegati documenti allegati. Rimuoverli prima di procedere.").
- Se cambiate costi o date dell'intervento dopo aver inserito le coperture, lo stato torna "RESIDUO DA COPRIRE" o "COPERTURE IN ECCESSO": le coperture non si adeguano da sole.
- In **Enti**, **Strutture Ricettive** e **Riepilogo Fatture** le fatture si leggono soltanto: si correggono dall'intervento.
