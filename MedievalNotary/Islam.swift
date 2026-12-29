// MARK: Mondo 2, le terre dell'Islam

let livelliIslam = [
    Livello(id: 1, titolo: "La biblioteca di Alessandria", luogo: "Il Cairo, metà del Trecento",
            introduzione: "Sei un testimone giurato: metti per iscritto gli atti davanti al cadì. Si racconta che un califfo abbia bruciato la biblioteca più famosa del mondo. È vero?",
            documenti: alessandria),
    Livello(id: 2, titolo: "L'elefante del califfo", luogo: "Baghdad, metà del IX secolo",
            introduzione: "Un mercante torna dalla terra dei Franchi con dei libri latini. Dicono che Harun al-Rashid abbia regalato un elefante a Carlo Magno.",
            documenti: elefante),
    Livello(id: 3, titolo: "Saladino a Gerusalemme", luogo: "Damasco, inizio del Duecento",
            introduzione: "Gerusalemme è stata presa due volte in meno di un secolo. Il sultano è morto da poco ed è già una leggenda: separa i fatti dalle lodi.",
            documenti: gerusalemme),
]

// MARK: 1. La biblioteca di Alessandria

private let alessandria = [
    Documento(id: "A", titolo: "Ibn al-Qifti, Storia dei sapienti", paragrafi: [
        "Ibn al-Qifti, erudito e visir ad Aleppo, nacque intorno al 1172 e morì nel 1248.",
        "**La richiesta.** Gli Arabi hanno preso Alessandria, nel 642. Il sapiente Yahya chiede al generale ʿAmr i libri dei re antichi.",
        "**La risposta.** ʿAmr scrive al califfo Omar, che risponde: se quei libri concordano con il Libro di Dio sono superflui, se lo contraddicono non servono. Distruggili.",
        "**Le terme.** I libri vengono divisi tra i bagni pubblici della città e bruciati nelle stufe. Bastano per sei mesi.",
    ], fonte: "Riassunto dalla traduzione di E. Cottrell, dall'edizione di J. Lippert: [Roger Pearse](https://roger-pearse.com/weblog/2010/09/24/al-qifti-on-the-destruction-of-the-library-of-alexandria). Date: [Wikipedia, «Al-Qifti»](https://en.wikipedia.org/wiki/Al-Qifti).",
    portatore: Visitatore(figura: .mercanteOriente, nome: "Hasan il libraio", battuta: "Sei mesi di bagni caldi! Ibn al-Qifti lo racconta come se fosse lì.", richiesta: Richiesta(
        affermazione: "Ibn al-Qifti fu testimone dell'incendio che racconta.",
        giusto: .timbro(.respinto),
        indizio: "Confronta l'anno in cui fu presa Alessandria con quello in cui nacque l'autore.",
        spiegazione: "Tra la conquista del 642 e la nascita di Ibn al-Qifti passano più di cinque secoli."))),
    Documento(id: "B", titolo: "ʿAbd al-Latif, Relazione sull'Egitto", paragrafi: [
        "ʿAbd al-Latif, medico di Baghdad, morì nel 1231. Descrive le rovine viste ad Alessandria.",
        "**La colonna.** Ammira un'enorme colonna di granito rosso. Un governatore di Saladino ha fatto gettare in mare le altre, più di quattrocento.",
        "**La biblioteca.** Crede che lì insegnasse Aristotele e che lì fosse la biblioteca che ʿAmr bruciò con il permesso di Omar.",
    ], fonte: "Riassunto dal passo tradotto da [Roger Pearse](https://roger-pearse.com/weblog/2010/09/10/abd-al-latifs-account-of-egypt-and-the-destruction-of-the-library-of-alexandria), dalla versione francese di S. de Sacy, 1810.",
    portatore: Visitatore(figura: .sapiente, nome: "Maestro Ibrahim", battuta: "Due autori, la stessa accusa. Mostratemi dove, parola per parola.", richiesta: Richiesta(
        affermazione: "Due autori del Duecento dicono che il califfo Omar approvò la distruzione dei libri.",
        giusto: .passi([Passo(documento: "A", paragrafo: 2), Passo(documento: "B", paragrafo: 2)]),
        indizio: "Cerca in tutti e due i documenti il nome del califfo, non quello del generale.",
        spiegazione: "Due voci, ma tarde: scrivono entrambi circa sei secoli dopo. Ripetere un racconto non lo rende più vero."))),
    Documento(id: "C", titolo: "Una biblioteca, molte fini", paragrafi: [
        schedaModerna,
        "**48 a.C.** Giulio Cesare, assediato, incendia le navi nel porto. Secondo Plutarco il fuoco distrugge la grande biblioteca; altri parlano solo di magazzini.",
        "**270-275.** Alessandria è presa da Palmira e poi ripresa dall'imperatore: gli scontri distruggono probabilmente ciò che restava.",
        "**391.** Il Serapeo, che aveva ospitato una biblioteca più piccola, è demolito dopo un decreto del vescovo Teofilo.",
    ], fonte: "[Wikipedia, «Library of Alexandria»](https://en.wikipedia.org/wiki/Library_of_Alexandria).",
    portatore: Visitatore(figura: .copista, nome: "Maryam la copista", battuta: "Quante volte può morire una biblioteca? Io ne conto più d'una.", richiesta: Richiesta(
        affermazione: "La biblioteca aveva subito gravi danni già prima della conquista araba.",
        giusto: .timbro(.registrato),
        indizio: "Metti in fila le date del documento C e confrontale con il 642.",
        spiegazione: "Incendi, guerre e demolizioni sono tutti anteriori al 642. Forse a quell'epoca la grande biblioteca non esisteva più da secoli."))),
    Documento(id: "D", titolo: "Perché nacque il racconto?", paragrafi: [
        schedaModerna,
        "Molti storici non credono alla storia di Omar: compare più di cinquecento anni dopo i fatti.",
        "**Diana Delia.** Forse era un esempio morale, per invitare i musulmani alla devozione in tempi incerti.",
        "**Bernard Lewis.** Forse nacque al tempo di Saladino, per giustificare la vendita all'asta delle raccolte dei Fatimidi.",
    ], fonte: "[Wikipedia, «Library of Alexandria»](https://en.wikipedia.org/wiki/Library_of_Alexandria), che riporta i due studiosi. I loro studi non sono stati letti.",
    portatore: Visitatore(figura: .cadi, nome: "Il cadì Yusuf", battuta: "Ora so chi inventò tutto, e perché: Saladino! Mettetelo agli atti.", richiesta: Richiesta(
        affermazione: "Il racconto fu inventato per difendere Saladino.",
        giusto: .timbro(.nonProvato),
        indizio: "Quante spiegazioni trovi nel documento D? Come sono introdotte?",
        spiegazione: "È un'ipotesi, e non la sola. Dubitare del racconto è ragionevole, ma sapere chi lo inventò è un'altra cosa."))),
]

// MARK: 2. L'elefante del califfo

private let elefante = [
    Documento(id: "A", titolo: "Annali del regno dei Franchi", paragrafi: [
        "Cronaca vicina alla corte di Carlo, scritta anno per anno.",
        "**801.** In ottobre Isacco l'ebreo, inviato di Carlo, torna dall'Africa con l'elefante e sbarca a Portovenere. Le Alpi sono coperte di neve: passa l'inverno a Vercelli.",
        "**802.** Il 20 luglio Isacco arriva ad Aquisgrana e consegna all'imperatore tutti i doni del re dei Persiani. L'elefante si chiama Abul Abaz.",
        "**810.** Carlo è oltre il Reno, in attesa delle truppe, quando l'elefante muore all'improvviso.",
    ], fonte: "Testo latino: [The Latin Library](https://www.thelatinlibrary.com/annalesregnifrancorum.html). Per l'810: [Wikipedia, «Abul-Abbas»](https://en.wikipedia.org/wiki/Abul-Abbas).",
    portatore: Visitatore(figura: .mercanteOriente, nome: "Farid il mercante", battuta: "Dal porto al palazzo in un lampo! Gli elefanti corrono, sapete?", richiesta: Richiesta(
        affermazione: "L'elefante arrivò da Carlo nello stesso anno in cui sbarcò in Italia.",
        giusto: .timbro(.respinto),
        indizio: "Che cosa fermò Isacco a Vercelli?",
        spiegazione: "Sbarcò nell'ottobre dell'801, ma la neve chiudeva le Alpi. Arrivò ad Aquisgrana solo il 20 luglio 802."))),
    Documento(id: "B", titolo: "Eginardo, Vita di Carlo", paragrafi: [
        "Eginardo visse alla corte di Carlo Magno e ne scrisse la vita.",
        "**L'amicizia.** «Aronne, re dei Persiani», che dominava quasi tutto l'Oriente, avrebbe stimato Carlo più di ogni altro sovrano della terra.",
        "**Il dono.** Carlo gli aveva chiesto un elefante. Il re gli mandò l'unico che aveva.",
    ], fonte: "Riassunto dalla traduzione inglese: [Fordham Sourcebook](https://sourcebooks.fordham.edu/basis/einhard.asp).",
    portatore: Visitatore(figura: .sapiente, nome: "Jaʿfar lo scriba", battuta: "Re dei Persiani? Il nostro califfo? Fatemi vedere dove lo scrivono.", richiesta: Richiesta(
        affermazione: "Due testi latini chiamano il califfo «re dei Persiani».",
        giusto: .passi([Passo(documento: "A", paragrafo: 2), Passo(documento: "B", paragrafo: 1)]),
        indizio: "In A il titolo compare quando arrivano i doni. In B accanto a un nome storpiato: Aronne.",
        spiegazione: "Harun diventa Aronne e il califfo diventa re dei Persiani: i Franchi raccontano l'Oriente con le parole che conoscono."))),
    Documento(id: "C", titolo: "Annali, il foglio dell'802",
              manoscritto: Manoscritto(righe: ["Isaac cum elefanto", "et ceteris", "#", "quae a rege Persarum", "missa sunt"],
                                       parola: "muneribus", nascoste: [0, 3, 4, 6], intruse: "tap"), paragrafi: [
        "**Traduzione.** \"Isacco, con l'elefante e gli altri [...] che erano stati mandati dal re dei Persiani\".",
        "**Il contesto.** La frase racconta l'arrivo ad Aquisgrana.",
    ], fonte: "Testo latino: [The Latin Library](https://www.thelatinlibrary.com/annalesregnifrancorum.html), anno 802.",
    portatore: Visitatore(figura: .copista, nome: "Zaynab la dotta", battuta: "Un goccio di tè sull'inchiostro... Che cosa portava, oltre all'elefante?", richiesta: Richiesta(
        affermazione: "La parola coperta è muneribus.",
        giusto: .parola("muneribus"),
        indizio: "Che cosa manda un re a un altro re? In latino al singolare è «munus», qui finisce in -ibus.",
        spiegazione: "Muneribus, «doni». Gli Annali non dicono quali: l'elefante ha rubato la scena a tutto il resto."))),
    Documento(id: "D", titolo: "Un elefante che cambia colore", paragrafi: [
        schedaModerna,
        "**Le fonti antiche.** Gli Annali, Eginardo e il monaco irlandese Dicuil, nell'825, ricordano l'elefante. Nessuno dice che fosse bianco.",
        "**Il bianco.** Compare in un libro del 1902 e poi in altri testi moderni, senza prove.",
        "**La specie.** Nessuna fonte dice se fosse asiatico o africano.",
    ], fonte: "[Wikipedia, «Abul-Abbas»](https://en.wikipedia.org/wiki/Abul-Abbas).",
    portatore: Visitatore(figura: .cadi, nome: "Un cadì curioso", battuta: "Bianco come il latte, giurano tutti. Ma chi lo ha scritto per primo?", richiesta: Richiesta(
        affermazione: "Che l'elefante fosse bianco è un'aggiunta moderna, senza appoggio nelle fonti.",
        giusto: .timbro(.registrato),
        indizio: "Confronta la data del libro che parla di un elefante bianco con quella delle fonti antiche.",
        spiegazione: "Le fonti del IX secolo non parlano del colore. Il bianco appare più di mille anni dopo."))),
    Documento(id: "E", titolo: "Il silenzio di Baghdad", paragrafi: [
        schedaModerna,
        "Le ambasciate tra Carlo e Harun sono raccontate quasi solo da fonti latine. Negli scritti del califfato non si è trovato alcun cenno al dono.",
        "**Al-Tabari,** il grande storico arabo dell'epoca, di solito registra soltanto i rapporti con Bisanzio.",
        "**Un confronto.** Tace anche sulle ambasciate con la Cina, note solo da fonti cinesi.",
    ], fonte: "[Wikipedia, «Abbasid-Carolingian alliance»](https://en.wikipedia.org/wiki/Abbasid%E2%80%93Carolingian_alliance) e [«Abul-Abbas»](https://en.wikipedia.org/wiki/Abul-Abbas).",
    portatore: Visitatore(figura: .mamelucco, nome: "Una guardia", battuta: "Qui nessuno ne parla. Si vede che quel Carlo non contava niente!", richiesta: Richiesta(
        affermazione: "Le fonti arabe tacciono perché il califfo disprezzava Carlo.",
        giusto: .timbro(.nonProvato),
        indizio: "Al-Tabari ricorda le altre ambasciate? Il silenzio ha una sola spiegazione?",
        spiegazione: "Il silenzio si può spiegare in molti modi: gli storici arabi tacevano anche su altri regni. Un vuoto nelle fonti non è una prova."))),
]

// MARK: 3. Saladino a Gerusalemme

private let gerusalemme = [
    Documento(id: "A", titolo: "Le imprese dei Franchi", paragrafi: [
        "Cronaca latina scritta intorno al 1100-1101 da un anonimo legato a Boemondo, uno dei capi della prima crociata.",
        "**Luglio 1099.** «I nostri» entrano a Gerusalemme e inseguono i difensori, uccidendo fino al Tempio di Salomone.",
        "**La strage.** Il massacro è tale che i nostri camminano nel sangue fino alle caviglie.",
    ], fonte: "Riassunto dalla traduzione inglese: [Fordham Sourcebook, «Gesta Francorum»](https://sourcebooks.fordham.edu/source/gesta-cde.asp).",
    portatore: Visitatore(figura: .soldato, nome: "Un crociato", battuta: "Calunnie! Della strage parlano soltanto i nostri nemici.", richiesta: Richiesta(
        affermazione: "La strage del 1099 è raccontata solo dai nemici dei crociati.",
        giusto: .timbro(.respinto),
        indizio: "Da che parte stava chi scrive il documento A? Guarda chi sono «i nostri».",
        spiegazione: "Lo racconta un cronista crociato, e senza vergogna. Una testimonianza contro la propria parte pesa di più."))),
    Documento(id: "B", titolo: "La conquista della Terra Santa", paragrafi: [
        "Racconto latino di un cristiano che era in città: «con le mie orecchie» udì il banditore cercare difensori.",
        "**L'estate.** Nel 1187 Saladino distrugge l'esercito cristiano a Hattin. Il 20 settembre comincia l'assedio di Gerusalemme.",
        "**Il riscatto.** Dieci bisanti per ogni uomo, cinque per ogni donna, uno per i bambini. Chi non può pagare diventa bottino.",
        "**Il 2 ottobre** l'accordo è letto per le strade.",
    ], fonte: "Riassunto dalla traduzione di J. Brundage: [Fordham Sourcebook](https://sourcebooks.fordham.edu/source/1187saladin.asp).",
    portatore: Visitatore(figura: .mamelucco, nome: "Un veterano", battuta: "Io c'ero, ma la memoria mi inganna. Rimettete in fila le battaglie!", richiesta: Richiesta(
        affermazione: "Le due conquiste di Gerusalemme.",
        giusto: .ordine(["I crociati prendono Gerusalemme", "Saladino vince a Hattin", "Comincia l'assedio di Saladino", "Si legge l'accordo per la resa"]),
        indizio: "La prima conquista è nel documento A. Per il 1187 segui il documento B dall'estate a ottobre.",
        spiegazione: "Dal luglio 1099 all'ottobre 1187 passano ottantotto anni: chi vide la seconda conquista conosceva la prima solo dai racconti."))),
    Documento(id: "C", titolo: "Dopo la resa", paragrafi: [
        schedaModerna,
        "**Chi paga e chi no.** Con 30.000 dinari Baliano, che guida la difesa, libera 7.000 poveri. Saladino lascia andare gli anziani senza riscatto. Altri finiscono schiavi.",
        "**Il Santo Sepolcro.** Resta chiuso tre giorni. Qualcuno consiglia di demolirlo, ma Saladino lo riapre ai pellegrini, a pagamento.",
    ], fonte: "[Wikipedia, «Siege of Jerusalem (1187)»](https://en.wikipedia.org/wiki/Siege_of_Jerusalem_%281187%29).",
    portatore: Visitatore(figura: .copista, nome: "Safiya di Damasco", battuta: "In Occidente dicono che abbiamo distrutto la loro chiesa. Rispondete voi.", richiesta: Richiesta(
        affermazione: "Dopo la conquista del 1187 il Santo Sepolcro non fu demolito.",
        giusto: .timbro(.registrato),
        indizio: "Che cosa accadde dopo i tre giorni di chiusura?",
        spiegazione: "Fu riaperto ai pellegrini. Attenzione anche alla leggenda opposta: non tutti furono liberati, molti finirono schiavi."))),
    Documento(id: "D", titolo: "Le ragioni di un sultano", paragrafi: [
        schedaModerna,
        "**La minaccia.** Baliano avverte che, senza accordo, i difensori distruggeranno i luoghi santi dell'Islam e uccideranno i prigionieri musulmani.",
        "**Il calcolo.** Saladino vuole la città con meno sangue possibile, soprattutto della sua gente.",
        "**La generosità.** Libera molte nobildonne senza riscatto e concede altre liberazioni a chi gliele chiede.",
    ], fonte: "[Wikipedia, «Siege of Jerusalem (1187)»](https://en.wikipedia.org/wiki/Siege_of_Jerusalem_%281187%29).",
    portatore: Visitatore(figura: .sapiente, nome: "Un poeta di corte", battuta: "Scrivete: lo fece solo per bontà d'animo! Il mio poema finisce così.", richiesta: Richiesta(
        affermazione: "Saladino accettò la resa soltanto per bontà d'animo.",
        giusto: .timbro(.nonProvato),
        indizio: "Il documento D elenca una sola ragione? E chi può leggere nel cuore di un sultano?",
        spiegazione: "Ci furono gesti generosi, ma anche una minaccia seria e un calcolo. Le fonti mostrano ciò che fece, non che cosa pesò di più."))),
]
