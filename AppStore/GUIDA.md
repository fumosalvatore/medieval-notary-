# Pubblicare Medieval Notary: che cosa mettere e dove

I testi sono in `testi/it` e `testi/en-US`, gli screenshot in `screenshot/it` e `screenshot/en-US`.
In App Store Connect usa il menu delle lingue in alto a destra per aggiungere la seconda lingua (English (U.S.) o Italian).

## Prima di tutto
- [ ] Usa la build **6** di App Store Connect. **Non inviare la 5 o le precedenti:** manca la dichiarazione sulla privacy richiesta da Apple. (Xcode ha aumentato da solo il numero durante il caricamento.)

## Informazioni sull'app
| Campo | Che cosa mettere |
| --- | --- |
| Nome | `testi/it/nome.txt`, `testi/en-US/name.txt` |
| Sottotitolo | `testi/it/sottotitolo.txt`, `testi/en-US/subtitle.txt` |
| Categoria principale | Giochi, con sottocategorie Puzzle e Trivia |
| Categoria secondaria | Istruzione |
| Diritti sui contenuti | Sì, ci sono contenuti di terzi: brevi citazioni da fonti storiche e il font Jacquard 24 (licenza SIL OFL). Conferma solo se sei d'accordo. |
| URL privacy | `https://github.com/fumosalvatore/medieval-notary-/blob/main/AppStore/privacy.md` |

## Classificazione per età
La risposta è una tua dichiarazione. Queste sono quelle che consiglio, in base ai contenuti del gioco:

| Domanda | Risposta | Perché |
| --- | --- | --- |
| Controlli parentali, verifica dell'età | No | Non ci sono |
| Web senza limiti, contenuti degli utenti, social, chat, posizione, pubblicità | No | I collegamenti dei Credits si aprono nel browser, fuori dal gioco |
| Volgarità | Nessuna | |
| Orrore o paura | Rara | Peste, maschere, musica inquietante |
| Alcol, tabacco, droghe | Nessuna | |
| Informazioni mediche o benessere | Nessuna | La peste è trattata come storia |
| Temi maturi | Rara | Persecuzioni e guerre realmente accadute |
| Contenuti sessuali o nudità | Nessuna | |
| Violenza fantastica | Nessuna | |
| Violenza realistica | Rara | Stragi e torture raccontate solo a parole |
| Violenza prolungata o sadica | Nessuna | |
| Armi | Rara | Armi e assedi nominati nei documenti |
| Gioco d'azzardo, concorsi, casse premio | No | |

Risultato atteso: **13+**, per via della violenza realistica rara.

## Privacy dell'app
Alla domanda se raccogli dati rispondi **No, non raccogliamo dati da questa app**. Sullo store apparirà "Dati non raccolti".

## Prezzi e disponibilità
- **Prezzo:** gratis (0,00).
- **Paesi:** tutti tranne la Cina continentale, dove i giochi chiedono un numero di approvazione governativo.
- **Unione Europea (Digital Services Act):** dichiara di **non** essere un operatore commerciale.

## Pagina della versione 1.0
| Campo | Che cosa mettere |
| --- | --- |
| Screenshot iPhone, display grande | `screenshot/<lingua>/iPhone-grande` (2868 × 1320) |
| Screenshot iPhone, display medio | `screenshot/<lingua>/iPhone-medio` (2622 × 1206) |
| Screenshot iPad 13" | `screenshot/<lingua>/iPad-13` (2752 × 2064) |
| Testo promozionale | `testo-promozionale.txt`, `promotional-text.txt` |
| Descrizione | `descrizione.txt`, `description.txt` |
| Parole chiave | `parole-chiave.txt`, `keywords.txt` |
| URL assistenza | `https://github.com/fumosalvatore/medieval-notary-/blob/main/AppStore/assistenza.md` |
| URL marketing (facoltativo) | `https://github.com/fumosalvatore/medieval-notary-` |
| Copyright | `2026 Salvatore Fumo` |
| Build | 1.0 (6) |
| Accesso richiesto | No, togli la spunta |
| Note per la revisione | `testi/note-per-la-revisione.txt` |
| Contatto per la revisione | Il tuo nome, telefono ed email (li vede solo Apple) |
| Rilascio | Manuale, così scegli tu il giorno |

"Novità di questa versione" non serve per la prima versione. Carica gli screenshot nell'ordine dei numeri: i primi sono quelli che si vedono nei risultati di ricerca.

**iPhone Duo:** gli screenshot non sono obbligatori ora. Da aprile 2027 lo saranno per le app create con l'SDK iOS 27.1 o successivo.

## Invio
Premi **Aggiungi per la revisione**, poi **Invia per la revisione**.
