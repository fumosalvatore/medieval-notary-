// MARK: Mondo 3, la peste nera

let livelliPeste = [
    Livello(id: 1, titolo: "Le navi di Caffa", luogo: "Piacenza, dopo il 1348",
            introduzione: "La peste è passata e metà dei banchi è vuota. Uno dei tuoi colleghi, il notaio Gabriele de' Mussi, ha scritto come è cominciata. Ma che cosa ha visto davvero?",
            documenti: caffa),
    Livello(id: 2, titolo: "Il medico col becco", luogo: "Avignone, dopo il 1348",
            introduzione: "Figure mascherate si mettono in fila. Dicono di essere i medici della grande peste. Guarda bene le date, prima di credere alla maschera.",
            documenti: becco),
    Livello(id: 3, titolo: "I pozzi avvelenati", luogo: "Strasburgo, qualche anno dopo il 1349",
            introduzione: "Un'accusa falsa, messa per iscritto, è costata la vita a migliaia di ebrei. Questo fascicolo mostra che cosa può fare un falso.",
            documenti: pozzi),
]

// MARK: 1. Le navi di Caffa

private let caffa = [
    Documento(id: "A", titolo: "Gabriele de' Mussi, Storia del morbo", paragrafi: [
        "De' Mussi è notaio a Piacenza, come te. Scrive intorno al 1348.",
        "**L'assedio.** I Tartari assediano Caffa, colonia genovese in Crimea. Una malattia fulminea stermina il loro esercito.",
        "**I corpi.** Prima di andarsene, i Tartari lanciano i cadaveri dentro la città con le macchine da guerra, sperando che il fetore uccida tutti.",
        "**Le navi.** Alcuni marinai infetti fuggono da Caffa verso Genova, Venezia e altre terre cristiane, e con loro arriva la morte.",
        "**Il passaggio.** Poi scrive: è tempo di passare dall'Oriente all'Occidente, alle cose che «noi stessi abbiamo visto».",
    ], fonte: "Riassunto dalla traduzione di R. Horrox in [M. Wheelis, Emerging Infectious Diseases, 2002](https://wwwnc.cdc.gov/eid/article/8/9/01-0536_article).",
    portatore: Visitatore(figura: .dottore, nome: "Un dottore", battuta: "De' Mussi li vide volare sopra le mura, quei corpi. Scrivetelo!", richiesta: Richiesta(
        affermazione: "De' Mussi scrive di aver visto con i suoi occhi l'assedio di Caffa.",
        giusto: .timbro(.respinto),
        indizio: "Quando comincia a parlare di ciò che «noi stessi abbiamo visto»? Prima o dopo Caffa?",
        spiegazione: "Dice di aver visto ciò che accadde in Occidente, non l'assedio. Gli atti d'archivio lo mostrano al lavoro a Piacenza."))),
    Documento(id: "B", titolo: "Michele da Piazza, Cronaca", paragrafi: [
        "Michele è un cronista siciliano.",
        "**Le galee.** All'inizio di ottobre del 1347 dodici galee genovesi entrano nel porto di Messina. Chi parla con i marinai si ammala e muore.",
        "**I notai.** Molti vogliono fare testamento, ma preti e notai si rifiutano di entrare nelle case dei malati.",
        "**La fuga.** I messinesi scappano verso Catania, e la malattia li accompagna.",
    ], fonte: "Riassunto dalla traduzione inglese: [Università di Szeged, «Michael Platiensis on the Plague»](https://www.staff.u-szeged.hu/~gnovak/s99mplaguemp.htm).",
    portatore: Visitatore(figura: .becchino, nome: "Un becchino", battuta: "Io li ho sepolti. Ma da dove arrivava, quella cosa? Cercate voi.", richiesta: Richiesta(
        affermazione: "Due cronisti raccontano che la malattia arrivò con le navi.",
        giusto: .passi([Passo(documento: "A", paragrafo: 3), Passo(documento: "B", paragrafo: 1)]),
        indizio: "In A lascia stare l'assedio e segui i marinai. In B guarda chi entra nel porto di Messina.",
        spiegazione: "Due autori lontani tra loro danno lo stesso quadro: marinai infetti che sbarcano nei porti italiani."))),
    Documento(id: "C", titolo: "Boccaccio, Decameron",
              manoscritto: Manoscritto(righe: ["ed alcuna piú", "ed alcuna meno,", "le quali li volgari", "nominavan", "#"],
                                       parola: "gavoccioli", nascoste: [2, 4, 6, 8], intruse: "ter"), paragrafi: [
        "Boccaccio racconta la peste di Firenze, nella primavera del 1348.",
        "**I segni.** Nell'inguine o sotto le ascelle nascevano gonfiori grandi come una mela o come un uovo. Il popolo dava loro il nome che qui è macchiato.",
        "**Le macchie.** Poi comparivano chiazze nere o livide sulle braccia e sulle cosce.",
    ], fonte: "[Decameron, Introduzione alla prima giornata, Wikisource](https://it.wikisource.org/wiki/Decameron/Giornata_prima/Introduzione).",
    portatore: Visitatore(figura: .dottoreRosso, nome: "Un dottore", battuta: "La candela è colata sul foglio. Come li chiamava, il popolo?", richiesta: Richiesta(
        affermazione: "La parola coperta è gavoccioli.",
        giusto: .parola("gavoccioli"),
        indizio: "È un plurale, e somiglia a «bernoccoli». Dopo «ga» viene una v.",
        spiegazione: "Gavoccioli: oggi diciamo bubboni. Da qui il nome di peste bubbonica."))),
    Documento(id: "D", titolo: "Il cammino della peste", paragrafi: [
        schedaModerna,
        "**Ottobre 1347:** Messina.",
        "**Gennaio 1348:** Avignone, secondo il medico Guy de Chauliac.",
        "**Primavera 1348:** Firenze, secondo Boccaccio.",
        "**Estate 1349:** Strasburgo, secondo le cronache della città.",
    ], fonte: "Documenti B e C di questo fascicolo; [Wikipedia, «Guy de Chauliac»](https://en.wikipedia.org/wiki/Guy_de_Chauliac); [Fordham, «The Black Death and the Jews»](https://sourcebooks.fordham.edu/jewish/1348-jewsblackdeath.asp).",
    portatore: Visitatore(figura: .lutto, nome: "Una vedova", battuta: "Ha camminato più in fretta di me. Ditemi soltanto da dove è passata.", richiesta: Richiesta(
        affermazione: "La peste era a Messina prima di arrivare ad Avignone e a Firenze.",
        giusto: .timbro(.registrato),
        indizio: "Leggi le date nell'ordine, dal 1347 al 1349.",
        spiegazione: "Messina è colpita già nell'ottobre 1347, mesi prima delle altre due città."))),
    Documento(id: "E", titolo: "Caffa vista da oggi", paragrafi: [
        schedaModerna,
        "**A favore.** Il microbiologo Mark Wheelis ritiene possibile il lancio dei corpi, e che abbia portato il contagio in città.",
        "**I dubbi.** Il racconto di de' Mussi è di seconda mano e nessun'altra fonte lo conferma.",
        "**Le navi.** Per Wheelis la peste sarebbe arrivata nel Mediterraneo comunque, con i topi e le pulci delle navi mercantili.",
    ], fonte: "[M. Wheelis, Emerging Infectious Diseases, 2002](https://wwwnc.cdc.gov/eid/article/8/9/01-0536_article).",
    portatore: Visitatore(figura: .dottoreBianco, nome: "Un dottore", battuta: "Tutta la peste d'Europa per colpa di una catapulta. Che finale!", richiesta: Richiesta(
        affermazione: "La peste arrivò in Europa per colpa dei cadaveri lanciati a Caffa.",
        giusto: .timbro(.nonProvato),
        indizio: "Quante fonti raccontano il lancio? E la peste aveva bisogno di quella catapulta per viaggiare?",
        spiegazione: "Il lancio è possibile, ma ne parla una sola fonte, di seconda mano. E le navi bastavano a portare la malattia."))),
]

// MARK: 2. Il medico col becco

private let becco = [
    Documento(id: "A", titolo: "Guy de Chauliac, Grande chirurgia", paragrafi: [
        "Guy è il medico del papa ad Avignone. Quando altri medici fuggono, lui resta. Si ammala e guarisce.",
        "**Quando.** La mortalità comincia nel gennaio 1348 e dura sette mesi.",
        "**La prima forma.** Per due mesi: febbre continua e sputi di sangue. Si muore in tre giorni.",
        "**La seconda forma.** Nel tempo restante: febbre e ascessi sotto le ascelle e nell'inguine. Si muore in cinque giorni.",
    ], fonte: "Riassunto da [Wikipedia, «Guy de Chauliac»](https://en.wikipedia.org/wiki/Guy_de_Chauliac), che cita il passo in traduzione.",
    portatore: Visitatore(figura: .chierico, nome: "Un chierico", battuta: "Il maestro Guy ha scritto tutto, perfino mentre aveva la febbre.", richiesta: Richiesta(
        affermazione: "Guy de Chauliac distinse due forme della malattia.",
        giusto: .timbro(.registrato),
        indizio: "Confronta i sintomi e i giorni che passano prima della morte.",
        spiegazione: "Sono quelle che oggi chiamiamo peste polmonare e peste bubbonica: lo capì osservando i malati."))),
    Documento(id: "B", titolo: "Boccaccio: i rimedi", paragrafi: [
        "Boccaccio descrive Firenze nel 1348.",
        "**I medici.** Contro quel male non sembrava servire «né consiglio di medico né vertú di medicina alcuna».",
        "**Gli odori.** Alcuni giravano portando al naso fiori, erbe odorose e spezie, perché l'aria puzzava di morti e di malati.",
        "**La fuga.** Altri dicevano che non c'era medicina migliore che scappare.",
    ], fonte: "[Decameron, Introduzione alla prima giornata, Wikisource](https://it.wikisource.org/wiki/Decameron/Giornata_prima/Introduzione).",
    portatore: Visitatore(figura: .dottoreBianco, nome: "Un dottore", battuta: "Noi medici li guarivamo tutti. Chiedete a Boccaccio!", richiesta: Richiesta(
        affermazione: "Secondo Boccaccio i medici sapevano curare la peste.",
        giusto: .timbro(.respinto),
        indizio: "Rileggi il passo tra virgolette: che cosa serviva contro quel male?",
        spiegazione: "Boccaccio dice il contrario: nessun consiglio di medico e nessuna medicina sembravano servire."))),
    Documento(id: "C", titolo: "Il costume col becco", paragrafi: [
        schedaModerna,
        "**1619.** Charles de Lorme, medico del re di Francia, avrebbe descritto un abito di cuoio con un naso lungo mezzo piede, a forma di becco.",
        "**1656.** Il costume è legato alla peste di Roma e di Napoli. Lo raffigura un trattato di Jean-Jacques Manget, del 1721.",
        "**A che cosa serviva.** Il becco si riempiva di fiori, erbe e profumi per tenere lontana l'aria cattiva, ritenuta causa del male.",
    ], fonte: "[Wikipedia, «Plague doctor costume»](https://en.wikipedia.org/wiki/Plague_doctor_costume).",
    portatore: Visitatore(figura: .dottore, nome: "Il dottor Becco", battuta: "Nel 1348 giravo per Firenze proprio con questa maschera. Giuro!", richiesta: Richiesta(
        affermazione: "Questi documenti mostrano medici con la maschera a becco già nel 1348.",
        giusto: .timbro(.respinto),
        indizio: "Qual è la data più antica in cui compare il becco? E Guy e Boccaccio ne parlano?",
        spiegazione: "Il becco appare nel Seicento, quasi tre secoli dopo. Il medico mascherato del Medioevo è un falso storico: lo hai smascherato."))),
    Documento(id: "D", titolo: "I maestri di Parigi, ottobre 1348", paragrafi: [
        "Il re di Francia chiede alla facoltà di medicina di Parigi le cause dell'epidemia.",
        "**Il cielo.** Il 20 marzo 1345, un'ora dopo mezzogiorno, tre pianeti si sono congiunti nell'Acquario.",
        "**L'aria.** Vapori malsani saliti dalla terra e dall'acqua hanno corrotto l'aria. Respirata, arriva al cuore e lo guasta.",
        "**Il dubbio.** I maestri ammettono di non poter spiegare tutto.",
    ], fonte: "Riassunto dalla traduzione di R. Horrox: [University of Wisconsin-Milwaukee](https://sites.uwm.edu/carlin/?p=1011).",
    portatore: Visitatore(figura: .dottoreRosso, nome: "Un dottore", battuta: "Il mio becco è giovane, ma l'idea che c'è dentro è vecchia. Provatelo.", richiesta: Richiesta(
        affermazione: "Nel Trecento come nel Seicento i medici davano la colpa all'aria cattiva.",
        giusto: .passi([Passo(documento: "C", paragrafo: 3), Passo(documento: "D", paragrafo: 2)]),
        indizio: "In C leggi a che cosa serviva il becco. In D non guardare le stelle, ma ciò che si respira.",
        spiegazione: "La maschera è del Seicento, ma la teoria era antica. Era sbagliata: la peste viene da un batterio, portato spesso dalle pulci."))),
    Documento(id: "E", titolo: "Due maschere nei musei", paragrafi: [
        schedaModerna,
        "Le sole due maschere conosciute sono del Seicento e sono state trovate in Germania.",
        "**Il problema.** Per quella regione non risultano epidemie che corrispondano a quelle maschere.",
        "**Il teatro.** Il medico della peste è anche una maschera del carnevale di Venezia. Per alcuni storici la figura nacque dalla fantasia.",
    ], fonte: "[Wikipedia, «Plague doctor costume»](https://en.wikipedia.org/wiki/Plague_doctor_costume). Gli studi citati non sono stati letti.",
    portatore: Visitatore(figura: .dottoreBianco, nome: "Un collezionista", battuta: "Questa maschera ha visto morire mille malati. La vendo con certificato!", richiesta: Richiesta(
        affermazione: "Le due maschere conservate furono usate da medici durante la peste.",
        giusto: .timbro(.nonProvato),
        indizio: "Esistono le maschere, certo. Ma esiste una prova che qualcuno le portasse tra i malati?",
        spiegazione: "Potrebbero venire dalla medicina o dal teatro. Un oggetto antico non racconta da solo come fu usato."))),
]

// MARK: 3. I pozzi avvelenati

private let pozzi = [
    Documento(id: "A", titolo: "Il verbale di Agimet, 1348", paragrafi: [
        "Verbale di un'inchiesta ordinata dal conte di Savoia, a Châtel, nell'ottobre 1348.",
        "**Il motivo.** Gli ebrei sono in carcere perché corre voce che abbiano avvelenato i pozzi.",
        "**L'interrogatorio.** Agimet, ebreo di Ginevra, è messo «un poco» alla tortura. Più tardi è torturato di nuovo, e allora confessa.",
        "**La confessione.** Dice di aver sparso veleno a Venezia, in Puglia, in Calabria e a Tolosa. Non sa dire se qualcuno sia morto.",
    ], fonte: "Riassunto dalla traduzione di J. Marcus, 1938: [Fordham Jewish History Sourcebook](https://sourcebooks.fordham.edu/jewish/1348-jewsblackdeath.asp).",
    portatore: Visitatore(figura: .chierico, nome: "Uno scrivano", battuta: "Ha confessato davanti a testimoni. Il verbale è in regola, no?", richiesta: Richiesta(
        affermazione: "Agimet confessò di sua volontà.",
        giusto: .timbro(.respinto),
        indizio: "Che cosa accadde prima che confessasse?",
        spiegazione: "Confessò dopo due torture. Un verbale può essere in perfetta regola e contenere una menzogna."))),
    Documento(id: "B", titolo: "Le bolle di Clemente VI, 1348", paragrafi: [
        "Il papa, ad Avignone, scrive due volte: il 6 luglio e il 26 settembre 1348.",
        "**L'inganno.** Chi accusa gli ebrei della peste si è lasciato sedurre dal diavolo.",
        "**L'argomento.** Non può essere vero: la stessa peste colpisce anche gli ebrei, e popoli che non sono mai vissuti accanto a loro.",
        "**L'effetto.** Il papa protegge gli ebrei ad Avignone. Altrove è poco ascoltato.",
    ], fonte: "Riassunto da [Wikipedia, «Persecution of Jews during the Black Death»](https://en.wikipedia.org/wiki/Persecution_of_Jews_during_the_Black_Death).",
    portatore: Visitatore(figura: .dottore, nome: "Un dottore", battuta: "Vengo dal futuro e mi chiedo: nessuno, allora, disse che era falso?", richiesta: Richiesta(
        affermazione: "Già nel 1348 qualcuno scrisse che l'accusa era falsa.",
        giusto: .timbro(.registrato),
        indizio: "Che cosa pensa il papa di chi accusa gli ebrei?",
        spiegazione: "Lo scrisse il papa, due volte, e con un argomento solido. La verità era disponibile: non fu ascoltata."))),
    Documento(id: "C", titolo: "L'epitaffio di Asher, Toledo 1349", paragrafi: [
        "Iscrizione in ebraico, in versi, sulla tomba di un ragazzo ebreo.",
        "**Il ragazzo.** Asher aveva quindici anni, e la sapienza di un uomo di ottanta.",
        "**La morte.** Morì di peste nell'estate del 1349, pochi giorni dopo aver messo su casa.",
        "**Il padre.** Resta solo, nel dolore. Che il Dio del cielo lo consoli.",
    ], fonte: "Riassunto dalla traduzione di J. Marcus, 1938: [Fordham Jewish History Sourcebook](https://sourcebooks.fordham.edu/jewish/1348-jewsblackdeath.asp).",
    portatore: Visitatore(figura: .studioso, nome: "Un viaggiatore", battuta: "Ho copiato una tomba. Mettetela accanto alle parole del papa.", richiesta: Richiesta(
        affermazione: "La peste uccideva anche gli ebrei.",
        giusto: .passi([Passo(documento: "B", paragrafo: 2), Passo(documento: "C", paragrafo: 2)]),
        indizio: "In B cerca l'argomento del papa. In C il passo che dice di che cosa morì Asher.",
        spiegazione: "Il papa lo afferma e una tomba lo conferma. L'accusa cade davanti a un ragazzo di quindici anni."))),
    Documento(id: "D", titolo: "La cronaca di Strasburgo", paragrafi: [
        "La cronaca usa il racconto di un cittadino che probabilmente vide i fatti.",
        "**Il consiglio.** I rappresentanti della città dicono di non sapere nulla di male degli ebrei. Il consiglio viene deposto.",
        "**14 febbraio 1349.** Gli ebrei sono bruciati nel loro cimitero. I debiti verso di loro sono cancellati e il denaro è diviso.",
        "**La peste.** Arriva a Strasburgo nell'estate dello stesso anno.",
        "**Il giudizio.** «Il denaro fu la cosa che uccise gli ebrei.»",
    ], fonte: "Riassunto dalla traduzione di J. Marcus, 1938: [Fordham Jewish History Sourcebook](https://sourcebooks.fordham.edu/jewish/1348-jewsblackdeath.asp).",
    portatore: Visitatore(figura: .lutto, nome: "Una testimone", battuta: "Dissero che era per fermare la peste. Guardate le date, notaio.", richiesta: Richiesta(
        affermazione: "A Strasburgo la strage avvenne prima che arrivasse la peste.",
        giusto: .timbro(.registrato),
        indizio: "Confronta il mese della strage con la stagione in cui arrivò la malattia.",
        spiegazione: "Strage a febbraio, peste in estate. Gli ebrei furono uccisi per una malattia che in città non c'era ancora."))),
    Documento(id: "E", titolo: "Il numero delle vittime", paragrafi: [
        schedaModerna,
        "La cronaca parla di circa duemila persone portate nel cimitero.",
        "**Chi fu risparmiato.** Chi accettò il battesimo ebbe salva la vita. Secondo alcuni furono un migliaio.",
        "**Altrove.** Massacri simili avvennero in moltissime altre città, lungo il Reno e oltre.",
    ], fonte: "Traduzione e note di J. Marcus: [Fordham Jewish History Sourcebook](https://sourcebooks.fordham.edu/jewish/1348-jewsblackdeath.asp).",
    portatore: Visitatore(figura: .dottoreRosso, nome: "Un dottore", battuta: "Un notaio vuole numeri precisi. Scrivete duemila morti, tondi tondi.", richiesta: Richiesta(
        affermazione: "A Strasburgo furono uccise esattamente duemila persone.",
        giusto: .timbro(.nonProvato),
        indizio: "Che cosa dice la cronaca del numero? E che cosa accadde a chi accettò il battesimo?",
        spiegazione: "La strage è certa, il numero esatto no. Ammettere un dubbio sulle cifre non toglie nulla alla verità del massacro."))),
]
