/// Un gruppo di livelli con la sua epoca, i suoi personaggi, i suoi colori e la sua musica.
struct Mondo: Identifiable {
    let tema: Tema
    let nome: String
    let epoca: String
    let livelli: [Livello]
    var id: Int { tema.rawValue }
    /// Dove si salvano i progressi. Il primo mondo tiene la chiave di sempre.
    var chiave: String { id == 1 ? "risolti" : "risolti\(id)" }
}

enum Tema: Int, CaseIterable {
    case latino = 1, islam, peste
}

/// I testi come sono scritti, in italiano. Il gioco usa `mondi`, nella lingua del dispositivo.
let mondiItaliani = [
    Mondo(tema: .latino, nome: "L'Occidente latino", epoca: "Papi, imperatori e leggende", livelli: livelli),
    Mondo(tema: .islam, nome: "Le terre dell'Islam", epoca: "Il Cairo, Baghdad, Damasco", livelli: livelliIslam),
    Mondo(tema: .peste, nome: "La peste nera", epoca: "L'Europa dopo il 1347", livelli: livelliPeste),
]

struct Livello: Identifiable {
    let id: Int
    let titolo: String
    let luogo: String
    let introduzione: String
    let documenti: [Documento]
}

struct Documento: Identifiable {
    let id: String
    let titolo: String
    /// Il foglio da trascrivere, se il documento ne ha uno.
    var manoscritto: Manoscritto? = nil
    /// Paragrafi in Markdown.
    let paragrafi: [String]
    let fonte: String
    let portatore: Visitatore
}

/// Un testo con una parola macchiata, da ricomporre lettera per lettera.
struct Manoscritto {
    /// Le righe del foglio; `#` segna il posto della parola.
    let righe: [String]
    let parola: String
    /// Le posizioni delle lettere sotto la macchia.
    let nascoste: [Int]
    /// Lettere in più, che non servono.
    let intruse: String

    /// Le lettere tra cui scegliere, in ordine alfabetico per non suggerire nulla.
    var lettere: [Character] { (nascoste.map { Array(parola)[$0] } + intruse).sorted() }

    /// La parola come si vede, con un punto per ogni lettera coperta.
    var leggibile: String { componi([]) }

    /// Mette le lettere scelte sotto la macchia, da sinistra a destra.
    func componi(_ scelte: [Character]) -> String {
        String(parola.enumerated().map { i, c in
            guard let n = nascoste.firstIndex(of: i) else { return c }
            return n < scelte.count ? scelte[n] : "."
        })
    }
}

/// Chi porta il documento al banco e che cosa vuole far scrivere: personaggi e richieste sono inventati.
struct Visitatore {
    let figura: Figura
    let nome: String
    let battuta: String
    let richiesta: Richiesta
}

enum Figura {
    case chierico, monaco, studiosa, umanista, studioso, soldato, dama, mercante
    // le terre dell'Islam
    case cadi, sapiente, copista, mercanteOriente, mamelucco
    // la peste nera
    case dottore, dottoreRosso, dottoreBianco, becchino, lutto
}

/// Una frase da mettere nella Cronaca. Si risolve con i documenti arrivati fino a quel momento.
struct Richiesta {
    let affermazione: String
    let giusto: Risposta
    let indizio: String
    let spiegazione: String

    /// Affermare, negare, datare o trascrivere senza prove crea un falso; dubitare troppo o portare la prova sbagliata no.
    func giudica(_ r: Risposta) -> Giudizio {
        if r == giusto { return .fedele }
        return switch r {
        case .timbro(.nonProvato), .passi: .debole
        case .timbro, .ordine, .parola: .falso
        }
    }
}

/// I modi di rispondere.
enum Risposta: Equatable {
    case timbro(Timbro)
    /// I passi dei documenti che provano la frase.
    case passi(Set<Passo>)
    /// I fatti, dal più antico al più recente.
    case ordine([String])
    /// La parola letta sotto la macchia del manoscritto.
    case parola(String)

    /// Un ordine sempre uguale ma senza senso: per l'ultima lettera, poi la penultima e così via.
    static func mescola(_ fatti: [String]) -> [String] {
        fatti.sorted { String($0.reversed()) < String($1.reversed()) }
    }
}

/// Un paragrafo di un documento.
struct Passo: Hashable {
    let documento: String
    let paragrafo: Int
}

extension Livello {
    /// Come si cita un passo: la lettera del documento e il titoletto, o l'inizio del paragrafo.
    func citazione(_ p: Passo) -> String {
        let testo = documenti.first { $0.id == p.documento }!.paragrafi[p.paragrafo]
        let pezzi = testo.split(separator: "**", omittingEmptySubsequences: false)
        let inizio = pezzi.count > 2 && pezzi[0].isEmpty ? String(pezzi[1].prefix { !".:".contains($0) }) : testo.split(separator: " ").prefix(5).joined(separator: " ") + "…"
        return "\(p.documento): \(inizio)"
    }
}

enum Timbro: String, CaseIterable {
    case registrato = "Registrato"
    case respinto = "Respinto"
    case nonProvato = "Non provato"
}

enum Giudizio {
    case fedele, debole, falso
}

let regoleItaliane = [
    "Premi **Avanti** per chiamare chi è in fila. Ognuno porta un documento e una richiesta. Finché non la risolvi, la fila non avanza.",
    "**Timbro.** Registrato se le fonti provano la frase, Respinto se la smentiscono, Non provato se non bastano.",
    "**Prove.** La Cronaca ti dice in quali documenti cercare. Aprili e tocca il passo giusto in ognuno.",
    "**Trascrizione.** Una macchia copre una parola del manoscritto. Ricomponila scegliendo le lettere: il resto del foglio ti aiuta.",
    "**Cronologia.** Tocca i fatti dal più antico al più recente.",
    "Se sbagli puoi creare un falso storico: premi **Raschia** e riprova.",
]

let avvertenzaItaliana = "Il notaio, i visitatori e le loro richieste sono inventati. I documenti sono reali, spesso riassunti; le traduzioni italiane sono nostre. I manoscritti macchiati sono disegni nostri con parole tratte dalle fonti, non foto di originali. Miniature, sigilli, scritte gotiche e mappe sono decorazioni moderne. I medici col becco sono una scelta di fantasia: la maschera è del Seicento, e un livello lo spiega."

let creditiItaliani = [
    "**Font.** Jacquard 24, di The Soft Type Project Authors, con licenza SIL Open Font License 1.1.",
    "**Disegni, musica e suoni.** Creati per questo gioco, senza brani o campioni di altri.",
]

// MARK: 1. La Donazione di Costantino

let donazione = [
    Documento(id: "A", titolo: "Constitutum Constantini", paragrafi: [
        "Si presenta come un atto dell'imperatore Costantino per papa Silvestro.",
        "**§9, il battesimo.** Costantino racconta che Silvestro lo battezzò e che guarì: *«ab omni me leprae squalore mundatum agnoscite»* (\"sappiate che sono stato mondato da ogni squallore della lebbra\").",
        "**§12, le sedi.** Il papa abbia il primato *«super quattuor praecipuas sedes Antiochenam, Alexandrinam, Constantinopolitanam et Hierosolymitanam»* (\"sulle quattro sedi principali di Antiochia, Alessandria, Costantinopoli e Gerusalemme\").",
        "**§17, il dono.** Al pontefice vanno *«Romae urbis et omnes Italias seu occidentalium regionum provincias, loca et civitates»* (\"[il palazzo e] le province, i luoghi e le città di Roma, di tutta l'Italia e delle regioni occidentali\").",
        "**§18, la partenza.** L'imperatore vuole trasferire il potere in Oriente e che *«in Byzantiae provincia in optimo loco nomini nostro civitatem aedificari»* (\"nella provincia di Bisanzio, in un luogo ottimo, sia edificata una città con il nostro nome\").",
        "**§19, i dignitari.** Tra quelli chiamati a rispettare l'atto compaiono i *«satrapes»* (\"satrapi\").",
        "**Data.** Roma, 30 marzo, *«domino nostro Flavio Constantino augusto quater et Gallicano viris clarissimis consulibus»* (consoli Costantino, per la quarta volta, e Gallicano).",
    ], fonte: "Testo latino: [The Latin Library](https://www.thelatinlibrary.com/donation.html), che non indica l'edizione riprodotta. L'edizione critica di H. Fuhrmann (MGH, 1968) non è stata consultata.",
    portatore: Visitatore(figura: .chierico, nome: "Un chierico", battuta: "L'atto di Costantino è perfetto, notaio. Registratelo.", richiesta: Richiesta(
        affermazione: "L'atto è coerente: nessun suo passo ne contraddice un altro.",
        giusto: .timbro(.respinto),
        indizio: "Confronta il §12 con il §18: che cosa esiste già, e che cosa deve ancora nascere?",
        spiegazione: "Il §12 nomina già la sede di Costantinopoli, mentre nel §18 la città deve ancora essere costruita."))),
    Documento(id: "B", titolo: "Eusebio di Cesarea, Vita di Costantino, IV, 61-64", paragrafi: [
        "Eusebio è un vescovo contemporaneo di Costantino e scrive per celebrarlo.",
        "Racconta che l'imperatore, ormai malato, raggiunse i sobborghi di Nicomedia, convocò i vescovi e chiese il battesimo. Disse che avrebbe voluto riceverlo nel Giordano.",
        "Lo battezzarono \"i prelati\", dei quali Eusebio non fa il nome. Morì poco dopo, nel giorno di Pentecoste.",
    ], fonte: "Riassunto dalla traduzione inglese di Richardson: [New Advent](https://www.newadvent.org/fathers/25024.htm).",
    portatore: Visitatore(figura: .monaco, nome: "Un monaco", battuta: "L'atto racconta un battesimo. Eusebio ne racconta un altro.", richiesta: Richiesta(
        affermazione: "Costantino fu battezzato solo alla fine della vita, non a Roma da papa Silvestro.",
        giusto: .timbro(.registrato),
        indizio: "Eusebio visse ai tempi di Costantino, mentre l'atto si contraddice da solo. A chi credi? Rileggi dove e quando l'imperatore chiese il battesimo.",
        spiegazione: "Eusebio, contemporaneo di Costantino, colloca il battesimo alla fine della vita, dopo l'arrivo nei sobborghi di Nicomedia. Il battesimo per mano di Silvestro è una leggenda."))),
    Documento(id: "C", titolo: "Elenco dei consoli romani", paragrafi: [
        "*Scheda moderna, fuori dal tempo del racconto.*",
        "**313:** Costantino (III) e Massimino Daia (III)",
        "**315:** Costantino (IV) e Licinio (IV)",
        "**317:** Ovinio Gallicano e Cesonio Basso",
        "**319:** Costantino (V) e Licinio Cesare",
    ], fonte: "[Wikipedia, List of Roman consuls](https://en.wikipedia.org/wiki/List_of_Roman_consuls). Da confrontare con un repertorio specialistico.",
    portatore: Visitatore(figura: .studiosa, nome: "Una studiosa", battuta: "Vengo da un altro secolo. La data dell'atto non regge: provatelo.", richiesta: Richiesta(
        affermazione: "La data dell'atto è sbagliata: lo prova il quarto consolato di Costantino.",
        giusto: .passi([Passo(documento: "A", paragrafo: 6), Passo(documento: "C", paragrafo: 2)]),
        indizio: "In A guarda la data, in fondo. In C cerca l'anno in cui Costantino è console per la quarta volta (IV).",
        spiegazione: "L'atto mette insieme Costantino, console per la quarta volta, e Gallicano. Ma nel quarto consolato, il 315, il collega era Licinio."))),
    Documento(id: "D", titolo: "Lorenzo Valla, Discorso sulla Donazione, 1440",
              manoscritto: Manoscritto(righe: ["Quis umquam", "# in", "consiliis Romanorum", "nominari audivit?"],
                                       parola: "satrapes", nascoste: [1, 2, 4, 5], intruse: "ceo"), paragrafi: [
        "**Traduzione.** \"Chi ha mai sentito nominare i [...] nei consigli dei Romani?\"",
        "Valla attacca il documento A: si burla di una parola usata lì per i dignitari.",
        "Quando l'atto sarebbe stato scritto, quel luogo *«Byzantium adhuc erat, non Constantinopolis»* (\"era ancora Bisanzio, non Costantinopoli\").",
        "Il latino è barbaro, indegno di un'età colta.",
        "Silvestro non prese mai possesso di ciò che gli sarebbe stato donato.",
        "Valla è di parte: scrive contro le pretese del papato.",
    ], fonte: "Testo e traduzione di Coleman, 1922, letti in parte: [Hanover](https://history.hanover.edu/texts/vallapart2.html).",
    portatore: Visitatore(figura: .umanista, nome: "Un umanista", battuta: "Accidenti, la cera! Proprio sulla parola più bella di Valla.", richiesta: Richiesta(
        affermazione: "Valla deride una parola dell'atto: satrapes.",
        giusto: .parola("satrapes"),
        indizio: "Valla cita l'atto. Apri il documento A e guarda come chiama i dignitari, al §19.",
        spiegazione: "Satrapes, satrapi: governatori persiani, non romani. Per Valla quella parola tradisce il falsario."))),
    Documento(id: "E", titolo: "La storia del testo", paragrafi: [
        "*Scheda moderna, fuori dal tempo del racconto.*",
        "Il manoscritto più antico conosciuto è del IX secolo (Parigi, Bibliothèque nationale, lat. 2777).",
        "Nel 1054 papa Leone IX cita la Donazione in una lettera a Michele Cerulario, patriarca di Costantinopoli.",
        "Gli studiosi hanno proposto date di composizione soprattutto tra il 750 e l'850 circa. Molti indicano Roma, alcuni l'area franca.",
    ], fonte: "[Catholic Encyclopedia, 1909](https://www.newadvent.org/cathen/05118a.htm) e [Wikipedia](https://en.wikipedia.org/wiki/Donation_of_Constantine). Gli studi recenti, come quello di J. Fried (2007), non sono stati letti.",
    portatore: Visitatore(figura: .studioso, nome: "Uno studioso", battuta: "Vengo dal futuro. Un papa bugiardo: che bella storia, no?", richiesta: Richiesta(
        affermazione: "Nel 1054 papa Leone IX sapeva di citare un falso.",
        giusto: .timbro(.nonProvato),
        indizio: "Il documento E dice che cosa fece il papa. Dice anche che cosa ne pensava?",
        spiegazione: "Sappiamo che Leone IX citò la Donazione, non che cosa ne pensasse. Molti ritengono che la credesse autentica, ma questi documenti non lo dimostrano."))),
]
