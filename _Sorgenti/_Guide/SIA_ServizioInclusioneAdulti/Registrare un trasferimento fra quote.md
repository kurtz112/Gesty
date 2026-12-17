# Registrare un trasferimento fra quote

Un trasferimento sposta budget da una quota di finanziamento a un'altra, oppure riduce un'assegnazione o restituisce una somma. Il finanziamento mantiene il suo importo assegnato: cambia il **Disponibile**, calcolato come assegnato + ricevuti − ceduti, e il residuo si calcola su quello.

## Prima di cominciare

Devono esistere in **Finanziamenti** la quota di origine con residuo sufficiente e, se serve, quella di destinazione.

## Registrare il trasferimento

1. Scegliete la sotto-voce **Trasferimenti** sotto **Finanziamenti** ed evidenziate nell'elenco in alto la quota da cui il budget esce (o quella che lo riceve).
2. Nel pannello **Trasferimenti** sotto l'elenco compaiono i trasferimenti in entrata e in uscita di quella quota, con **Data**, **Verso** (Entrata o Uscita), **Importo**, **Dalla Quota**, **Alla Quota** e **Motivo**. All'inizio la barra del pannello ha solo **Inserisci** e **Aggiorna**.
3. Premete **Inserisci**. **Dalla Quota** propone la quota evidenziata.
4. Compilate **Data**, **Importo**, **Motivo** (obbligatori, col segno rosso) e, se volete, **Note**.
5. Scegliete **Alla Quota**. Lasciatela vuota per una riduzione di assegnazione o una somma restituita.
6. Premete **Ok**. Subito dopo il salvataggio la riga può mostrare vuoti **Verso** e **Alla Quota**: premete **Aggiorna** e compaiono (sulla quota di origine, "Uscita").

![Il trasferimento fra quote, con l'esempio della guida](../immagini/SIA_ServizioInclusioneAdulti/Registrare-un-trasferimento-fra-quote-d1.png?larghezza=529)

Esempio: quota di origine con 10.000 euro assegnati; trasferimento di 1.000 a un'altra quota. L'origine resta con 10.000 assegnati, **Ceduti** 1.000, **Disponibile** 9.000; la destinazione (5.000 assegnati) ha **Ricevuti** 1.000 e **Disponibile** 6.000.

![Trasferimenti di una quota](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-10.png)

![Scheda di un trasferimento](../immagini/SIA_ServizioInclusioneAdulti/SIA_ServizioInclusioneAdulti-11.png)

## Se il programma rifiuta

| Messaggio | Che cosa significa | Che cosa fare |
|---|---|---|
| "L'importo del trasferimento deve essere maggiore di zero." | Importo nullo o negativo | Scrivete un importo positivo |
| "La quota di destinazione deve essere diversa da quella di origine." | Stessa quota nei due campi | Cambiate la destinazione |
| "Il trasferimento supera il residuo della quota di origine." | L'origine non ha abbastanza residuo | Riducete l'importo; il messaggio mostra residuo e importo |
| "Il trasferimento non si può ridurre, spostare o cancellare: la quota che lo ha ricevuto ha già impegnato questa somma con dei voucher." | La destinazione ha già usato quel budget | Liberate prima i voucher sulla quota destinataria |

Ogni messaggio ha, sotto il testo, le righe con la quota e gli importi (per esempio "Residuo disponibile: 7000.00", "Importo del trasferimento: 8000.00", "Residuo della quota: 460.00", "Importo che tornerebbe indietro: 1000.00") e i pulsanti **Dettagli**, **Richiedi assistenza** e **Chiudi**. Con **Chiudi** tornate alla scheda, che resta aperta.

⚠️ Un trasferimento già usato dalla destinazione non si cancella: prima di modificarlo guardate il residuo della quota che l'ha ricevuto. Il comando **Elimina** (il pulsante rosso della barra del pannello può apparire spento, ma il comando risponde) chiede "Elimino il record?" e poi esegue il controllo.

## Casi particolari

- Il trasferimento compare su entrambe le quote, in uscita sull'origine e in entrata sulla destinazione.
- Il dato è riportato nelle colonne **Ricevuti** e **Ceduti** di **Finanziamenti** e nel **Riepilogo Residui**.
