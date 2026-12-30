import AVFoundation
import CoreText
import SwiftUI

@main
struct MedievalNotaryApp: App {
    @Environment(\.scenePhase) private var fase

    init() {
        Preferenza.registra()
        // rispetta il tasto silenzioso e non ferma la musica di chi gioca
        try? AVAudioSession.sharedInstance().setCategory(.ambient)
        CTFontManagerRegisterFontsForURL(Bundle.main.url(forResource: "Jacquard24-Regular", withExtension: "ttf")! as CFURL, .process, nil)
    }

    var body: some Scene {
        WindowGroup {
            GiocoView()
                .soloOrizzontale()
                .preferredColorScheme(.light)
                .tint(.rubrica)
                .onChange(of: fase, initial: true) { Musica.aggiorna(attiva: fase == .active) }
                // un'altra app ha cominciato o smesso di suonare, oppure è finita una telefonata
                .onReceive(NotificationCenter.default.publisher(for: AVAudioSession.silenceSecondaryAudioHintNotification).receive(on: DispatchQueue.main)) { _ in
                    Musica.aggiorna(attiva: fase == .active)
                }
                .onReceive(NotificationCenter.default.publisher(for: AVAudioSession.interruptionNotification).receive(on: DispatchQueue.main)) { _ in
                    Musica.aggiorna(attiva: fase == .active)
                }
        }
    }
}

/// Il banco del notaio: la via in alto, il visitatore a sinistra, il tavolo a destra, i cassetti in basso.
struct BancoView: View {
    let livello: Livello
    let risolto: () -> Void
    let prosegui: () -> Void
    let esci: () -> Void

    private static let incarico = String(localized: "Incarico"), cronaca = String(localized: "Cronaca")
    private var documenti: [Documento] { livello.documenti }

    // shortcut: uscendo a metà si perde il livello in corso, salvarlo se diventerà più lungo di una seduta
    @State private var arrivati = 0
    /// La risposta consegnata a chi è allo sportello.
    @State private var risposta: Risposta?
    /// I passi toccati nei documenti e i fatti messi in fila, prima di consegnare.
    @State private var indicati: [Passo] = []
    @State private var sequenza: [String] = []
    /// Le lettere scelte per la parola macchiata, come posti tra quelle disponibili.
    @State private var lettere: [Int] = []
    @State private var falsi = 0
    @State private var sigillata = false
    /// I fogli sul tavolo, dal più basso al più alto.
    @State private var aperti = [incarico]
    @State private var posizioni: [String: CGPoint] = [:]
    @Environment(\.accessibilityReduceMotion) private var menoMovimento
    @Environment(\.tema) private var tema
    @Environment(\.dynamicTypeSize) private var testo
    private var testoGrande: Bool { testo.isAccessibilitySize }

    private var visitatore: Visitatore? { arrivati > 0 ? documenti[arrivati - 1].portatore : nil }
    private var risolta: Bool { visitatore.map { $0.richiesta.giusto == risposta } ?? true }

    var body: some View {
        VStack(spacing: 0) {
            Via(inFila: documenti.count - arrivati).frame(height: 60).ignoresSafeArea(edges: .horizontal)
                .overlay(alignment: .topTrailing) {
                    Button(action: esci) {
                        Text("Mappa").font(.goticoNome).foregroundStyle(Color.foglio)
                            .padding(.horizontal, 12).frame(minHeight: 44)
                            .background(Color.legno).border(Color.oro, width: 2)
                    }
                    .buttonStyle(Tasto())
                    .dynamicTypeSize(...DynamicTypeSize.large)
                    .padding(8)
                }
            HStack(spacing: 0) {
                sportello.frame(width: 190)
                tavolo
            }
            cassetti.frame(height: 50)
        }
        .background(Color.notte.ignoresSafeArea())
        .defersSystemGestures(on: .bottom) // i cassetti stanno sul bordo: serve un secondo gesto per uscire
        .sensoryFeedback(trigger: risposta) { _, nuova in
            guard let nuova, let giudizio = visitatore?.richiesta.giudica(nuova) else { return nil }
            return switch giudizio {
            case .fedele: .success
            case .debole: .warning
            case .falso: .error
            }
        }
    }

    // MARK: Sportello

    private var sportello: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .bottom) {
                Color.notte
                if arrivati > 0 {
                    Pixel.ritratto(documenti[arrivati - 1].portatore.figura)
                        .padding(.top, 8)
                        .id(arrivati)
                        .transition(menoMovimento ? .opacity : .asymmetric(insertion: .move(edge: .leading), removal: .move(edge: .trailing)))
                }
            }
            .clipped()
            VStack(alignment: .leading, spacing: 2) {
                if let chi = visitatore {
                    Text(chi.nome).font(.goticoNome)
                    Text("«\(chi.battuta)»").font(.nota)
                } else {
                    Text("Il tuo banco").font(.goticoNome)
                    Text("Leggi l'incarico, poi chiama il primo.").font(.nota)
                }
            }
            .foregroundStyle(Color.foglio)
            .dynamicTypeSize(...DynamicTypeSize.xLarge) // spazio fisso
            .padding(8)
            .frame(maxWidth: .infinity, minHeight: 96, alignment: .topLeading)
            .background(tema.banco)
            .overlay(alignment: .top) { Color.oro.frame(height: 2) }
            .accessibilityElement(children: .combine)
        }
    }

    // MARK: Tavolo

    private var tavolo: some View {
        GeometryReader { g in
            let misura = CGSize(width: min(g.size.width * 0.49, 420), height: g.size.height - 8)
            ZStack(alignment: .topLeading) {
                foglio(Self.incarico, tinta: .foglio, misura: misura, tavolo: g.size) {
                    Text(rubricato: "**\(livello.titolo).** \(livello.luogo).")
                    Text(livello.introduzione)
                    ForEach(regole, id: \.self) { Text(rubricato: $0) }
                }
                ForEach(documenti) { d in
                    foglio(d.id, lettera: d.id, titolo: d.titolo, tinta: .foglio, misura: misura, tavolo: g.size) {
                        if let m = d.manoscritto {
                            ManoscrittoView(manoscritto: m, letto: d.id != documenti[max(arrivati, 1) - 1].id || risolta)
                        }
                        ForEach(d.paragrafi.indices, id: \.self) { passo(d.paragrafi[$0], Passo(documento: d.id, paragrafo: $0)) }
                    }
                }
                foglio(Self.cronaca, tinta: Color(red: 0.93, green: 0.86, blue: 0.70), misura: misura, tavolo: g.size,
                       piede: basso(misura) && siTimbra ? AnyView(timbri(alti: 30)) : nil) {
                    if sigillata { esito } else if let visitatore { pagina(visitatore, timbriInFondo: basso(misura)) } else { Text("La pagina è ancora bianca. Chiama il primo della fila.") }
                }
            }
        }
        .clipped()
        .background(tema.tavolo)
    }

    /// Sui telefoni i timbri stanno fissi in fondo al foglio: sotto una frase lunga finirebbero nascosti.
    private func basso(_ misura: CGSize) -> Bool { misura.height < 340 }

    /// Chi è allo sportello aspetta un timbro.
    private var siTimbra: Bool {
        if !sigillata, risposta == nil, case .timbro = visitatore?.richiesta.giusto { true } else { false }
    }

    @ViewBuilder
    private func foglio(_ id: String, lettera: String? = nil, titolo: String? = nil, tinta: Color, misura: CGSize, tavolo: CGSize, piede: AnyView? = nil,
                        @ViewBuilder contenuto: () -> some View) -> some View {
        if let livello = aperti.firstIndex(of: id) {
            // la Cronaca nasce a destra, gli altri fogli a sinistra, così si confrontano subito
            let inizio = CGPoint(x: id == Self.cronaca ? tavolo.width - misura.width - 4 : 4, y: 4)
            Foglio(titolo: titolo ?? id, lettera: lettera, tinta: tinta, tavolo: tavolo,
                   posizione: Binding { posizioni[id] ?? inizio } set: { posizioni[id] = $0 },
                   davanti: { porta(id) }, chiudi: { aperti.removeAll { $0 == id }; Suono.carta.suona() },
                   piede: piede, contenuto: contenuto)
                .id(id == Self.cronaca ? "\(arrivati)\(sigillata)" : id) // ogni pagina riparte dall'alto
                .frame(width: misura.width, height: misura.height)
                .offset(x: (posizioni[id] ?? inizio).x, y: (posizioni[id] ?? inizio).y)
                .zIndex(Double(livello))
                // i fogli compaiono di colpo: un tocco durante un'animazione finirebbe su quello sotto
                .transition(.identity)
        }
    }

    /// Un paragrafo; quando servono le prove si può toccare.
    @ViewBuilder
    private func passo(_ testo: String, _ p: Passo) -> some View {
        let scelto = indicati.contains(p)
        let posti = passiRichiesti.count { $0.documento == p.documento }
        let riga = Text(rubricato: testo)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background { if scelto { Color.oro.opacity(0.45).padding(-4) } }
        if posti > 0, risposta == nil {
            Button {
                if scelto {
                    indicati.removeAll { $0 == p }
                } else {
                    // un passo in più prende il posto del più vecchio nello stesso documento
                    let qui = indicati.filter { $0.documento == p.documento } + [p]
                    indicati = indicati.filter { $0.documento != p.documento } + qui.suffix(posti)
                }
                Suono.carta.suona()
            } label: {
                riga.overlay { Rectangle().strokeBorder(Color.oltremare.opacity(0.5), style: StrokeStyle(lineWidth: 1, dash: [3])).padding(-4) }
                    .contentShape(.rect)
            }
                .buttonStyle(Tasto())
                .accessibilityAddTraits(scelto ? .isSelected : [])
        } else {
            riga
        }
    }

    /// I passi che chiede chi è allo sportello, se chiede delle prove.
    private var passiRichiesti: Set<Passo> {
        if case .passi(let p) = visitatore?.richiesta.giusto { p } else { [] }
    }

    private func porta(_ id: String) {
        guard aperti.last != id else { return }
        aperti.removeAll { $0 == id }
        aperti.append(id)
    }

    // MARK: Cassetti

    /// Il tasto grande: che cosa si può fare adesso, se si può fare qualcosa.
    private var prossimaMossa: (testo: String, azione: (@MainActor () -> Void)?) {
        if sigillata { return (String(localized: "Compiuto"), nil) }
        if risolta { return (arrivati < documenti.count ? String(localized: "Avanti!") : String(localized: "Sigilla"), { avanza() }) }
        if risposta != nil { return (String(localized: "Raschia"), { raschia() }) }
        switch visitatore?.richiesta.giusto {
        case .passi(let p):
            return indicati.count == p.count ? (String(localized: "Consegna"), { consegna(.passi(Set(indicati))) }) : (String(localized: "Trova le prove"), nil)
        case .ordine(let fatti):
            return sequenza.count == fatti.count ? (String(localized: "Consegna"), { consegna(.ordine(sequenza)) }) : (String(localized: "Metti in ordine"), nil)
        case .parola:
            guard let m = manoscritto, lettere.count == m.nascoste.count else { return (String(localized: "Trascrivi"), nil) }
            return (String(localized: "Consegna"), { consegna(.parola(m.componi(lettere.map { m.lettere[$0] }))) })
        default:
            return (String(localized: "Prima timbra"), nil)
        }
    }

    private var cassetti: some View {
        HStack(spacing: 8) {
            cassetto(Self.cronaca) { Text("Cronaca").font(.goticoNome).padding(.horizontal, 10) }
            Spacer(minLength: 0)
            cassetto(Self.incarico) { Text("Incarico").font(.goticoNome).padding(.horizontal, 10) }
            ForEach(documenti.indices, id: \.self) { i in
                if i < arrivati {
                    cassetto(documenti[i].id) { Capolettera(lettera: documenti[i].id, lato: 40) }
                } else {
                    Rectangle().strokeBorder(Color.legno, style: StrokeStyle(lineWidth: 2, dash: [4])).frame(width: 44, height: 44)
                        .accessibilityHidden(true)
                }
            }
            let mossa = prossimaMossa
            Button { mossa.azione?() } label: {
                Text(mossa.testo)
                    .font(.goticoTasto)
                    .frame(width: 174, height: 44)
                    .background(mossa.azione == nil ? Color.legno : Color.rubrica)
                    .border(Color.oro, width: 2)
            }
            .buttonStyle(Tasto(peso: .medium))
            .disabled(mossa.azione == nil)
        }
        .buttonStyle(Tasto())
        .foregroundStyle(Color.foglio)
        .dynamicTypeSize(...DynamicTypeSize.large) // spazio fisso
        .padding(.horizontal, 8)
    }

    /// Apre il foglio, lo porta davanti o, se è già davanti, lo ripone.
    private func cassetto(_ id: String, @ViewBuilder etichetta: () -> some View) -> some View {
        Button {
            if aperti.last == id { aperti.removeLast() } else { porta(id) }
            Suono.carta.suona()
        } label: {
            etichetta()
                .frame(minWidth: 44, minHeight: 44)
                .background(Color.legno)
                .overlay { Rectangle().strokeBorder(aperti.contains(id) ? Color.oro : .clear, lineWidth: 2) }
                .contentShape(.rect)
        }
        .accessibilityLabel(documenti.first { $0.id == id }.map { "\(id). \($0.titolo)" } ?? id)
        .accessibilityValue(aperti.last == id ? String(localized: "Davanti") : aperti.contains(id) ? String(localized: "Sul tavolo") : String(localized: "Riposto"))
    }

    // MARK: Cronaca

    private func avanza() {
        withAnimation(.easeOut(duration: 0.5)) {
            if arrivati < documenti.count {
                arrivati += 1
                indicati = []
                raschia()
                porta(documenti[arrivati - 1].id)
                Suono.campana.suona()
            } else {
                sigillata = true
                risolto()
                Suono.timbro.suona()
                // con il sigillo spezzato niente fanfara
                (falsi == 0 ? Suono.vittoria : .fedele).suona(dopo: 0.4)
            }
            porta(Self.cronaca)
        }
    }

    private func consegna(_ r: Risposta) {
        guard let richiesta = visitatore?.richiesta else { return }
        withAnimation(.easeIn(duration: 0.15)) { risposta = r }
        let giudizio = richiesta.giudica(r)
        if giudizio == .falso { falsi += 1 }
        Suono.timbro.suona()
        (giudizio == .fedele ? Suono.fedele : .falso).suona(dopo: 0.4)
        AccessibilityNotification.Announcement(verdetto(giudizio, r)).post()
    }

    /// Toglie la risposta sbagliata, come si raschiava l'inchiostro dalla pergamena.
    private func raschia() {
        risposta = nil
        indicati = indicati.filter(passiRichiesti.contains) // le prove giuste restano segnate
        sequenza = []
        lettere = []
        Suono.carta.suona()
    }

    private func verdetto(_ g: Giudizio, _ r: Risposta) -> String {
        switch (g, r) {
        case (.fedele, _): String(localized: "Cronaca fedele.")
        case (.falso, _): String(localized: "Hai creato un falso storico!")
        case (.debole, .passi): String(localized: "Non tutte le prove reggono.")
        case (.debole, _): String(localized: "Troppa prudenza: le fonti qui dicono abbastanza.")
        }
    }

    private func impronta(_ r: Risposta, _ g: Giudizio) -> Impronta {
        switch r {
        case .timbro(let t): Impronta(testo: t.nome, colore: t.colore)
        case .passi: Impronta(testo: String(localized: "Provato"), colore: g.colore)
        case .ordine: Impronta(testo: g == .fedele ? String(localized: "In ordine") : String(localized: "Fuori ordine"), colore: g.colore)
        case .parola: Impronta(testo: g == .fedele ? String(localized: "Trascritto") : String(localized: "Mal letto"), colore: g.colore)
        }
    }

    @ViewBuilder
    private func pagina(_ chi: Visitatore, timbriInFondo: Bool) -> some View {
        let richiesta = chi.richiesta
        if let risposta {
            // il verdetto sta in cima, così si vede senza scorrere
            let giudizio = richiesta.giudica(risposta)
            let proveSbagliate = if case .passi = risposta { giudizio != .fedele } else { false }
            if !proveSbagliate { // lì servono lo spazio per l'indizio e le caselle
                impronta(risposta, giudizio)
                    .frame(maxWidth: .infinity)
                    .transition(menoMovimento ? .opacity : .scale(scale: 2.5).combined(with: .opacity))
            }
            HStack(spacing: 8) {
                Pixel.segno(giudizio).frame(width: 22, height: 22)
                Text(verdetto(giudizio, risposta)).font(.evidenza).foregroundStyle(giudizio.colore)
            }
            Text(giudizio == .fedele ? richiesta.spiegazione : richiesta.indizio)
            if proveSbagliate { caselle }
            // con la parola mal letta la frase svelerebbe la soluzione
            if case .parola(let letta) = risposta, giudizio != .fedele {
                Text("Hai letto: \(letta)").font(.nota)
            } else {
                Text("«\(richiesta.affermazione)»").font(.nota)
            }
        } else {
            switch richiesta.giusto {
            case .timbro:
                Text("\(chi.nome) vuole che tu scriva:").font(.nota)
                Text("«\(richiesta.affermazione)»").font(.evidenza)
                if !timbriInFondo { timbri(alti: 44) }
            case .passi:
                Text("\(chi.nome) vuole le prove:").font(.nota)
                Text("«\(richiesta.affermazione)»").font(.evidenza)
                caselle
            case .ordine(let fatti):
                Text("\(chi.nome) vuole i fatti in ordine. Comincia dal più antico:").font(.nota)
                VStack(spacing: 4) {
                    ForEach(Risposta.mescola(fatti), id: \.self) { fatto($0) }
                }
            case .parola:
                Text("\(chi.nome) vuole la parola sotto la macchia:").font(.nota)
                    .dynamicTypeSize(...DynamicTypeSize.xLarge) // lascia posto alle lettere
                if let manoscritto { trascrizione(manoscritto) }
            }
        }
    }

    /// Una casella per ogni prova: dice in quale documento cercare e, dopo la consegna, se il passo era giusto.
    private var caselle: some View {
        VStack(spacing: 4) {
            ForEach(Set(passiRichiesti.map(\.documento)).sorted(), id: \.self) { doc in
                let scelti = indicati.filter { $0.documento == doc }
                ForEach(0..<passiRichiesti.count { $0.documento == doc }, id: \.self) { i in
                    let p = i < scelti.count ? scelti[i] : nil
                    Button {
                        porta(doc)
                        Suono.carta.suona()
                    } label: {
                        HStack(spacing: 8) {
                            Capolettera(lettera: doc, lato: 28)
                            Text(p.map(livello.citazione) ?? String(localized: "Apri \(doc) e tocca un passo")).font(.nota).lineLimit(Font.accessibile ? 2 : 1)
                            Spacer(minLength: 0)
                            if let p, risposta != nil {
                                Pixel.segno(passiRichiesti.contains(p) ? .fedele : .falso).frame(width: 18, height: 18)
                            }
                        }
                        .padding(.horizontal, 6)
                        .frame(minHeight: 44)
                        .background(p == nil ? Color.foglio : Color.oro.opacity(0.45))
                        .border(Color.oro)
                    }
                    .buttonStyle(Tasto())
                    .accessibilityValue(p == nil || risposta == nil ? "" : passiRichiesti.contains(p!) ? String(localized: "Giusto") : String(localized: "Sbagliato"))
                }
            }
        }
    }

    private func timbri(alti altezza: CGFloat) -> some View {
        HStack(spacing: 4) {
            ForEach(Timbro.allCases, id: \.self) { t in
                Button { consegna(.timbro(t)) } label: {
                    VStack(spacing: altezza < 44 ? 2 : 4) {
                        Pixel.timbro(t).frame(height: altezza)
                        Text(t.nome)
                            .font(.etichetta).lineLimit(1).minimumScaleFactor(0.7)
                            .dynamicTypeSize(...DynamicTypeSize.large) // spazio fisso
                            .foregroundStyle(t.colore)
                    }
                    .padding(.vertical, altezza < 44 ? 3 : 6)
                    .padding(.horizontal, 2)
                    .frame(maxWidth: .infinity)
                    .background(Color.foglio)
                    .border(Color.oro)
                }
                .buttonStyle(Tasto(peso: .heavy))
            }
        }
    }

    private var manoscritto: Manoscritto? { arrivati > 0 ? documenti[arrivati - 1].manoscritto : nil }

    /// La parola da ricomporre e le lettere tra cui scegliere. Una lettera già usata si tocca di nuovo per toglierla.
    private func trascrizione(_ m: Manoscritto) -> some View {
        let parola = m.componi(lettere.map { m.lettere[$0] })
        return VStack(spacing: 6) {
            HStack(spacing: 2) {
                ForEach(Array(parola.enumerated()), id: \.offset) { i, c in
                    Text(c == "." ? " " : String(c))
                        .font(.evidenza)
                        .foregroundStyle(m.nascoste.contains(i) ? Color.rubrica : .inchiostro)
                        .frame(maxWidth: .infinity, minHeight: 34)
                        .background(m.nascoste.contains(i) ? Color.foglio : .clear)
                        .overlay(alignment: .bottom) { (m.nascoste.contains(i) ? Color.rubrica : .inchiostro).frame(height: 2) }
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Parola: \(parola)")
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 4), spacing: 4) {
                ForEach(m.lettere.indices, id: \.self) { i in
                    let usata = lettere.contains(i)
                    Button {
                        if usata { lettere.removeAll { $0 == i } } else if lettere.count < m.nascoste.count { lettere.append(i) }
                        Suono.carta.suona()
                    } label: {
                        // nello stesso gotico del foglio, con la lettera moderna accanto
                        HStack(spacing: 6) {
                            Text(String(m.lettere[i])).font(.goticoLettera)
                            if !Font.accessibile { Text(String(m.lettere[i])).font(.nota) }
                        }
                        .foregroundStyle(usata ? Color.foglio : .inchiostro)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .background(usata ? Color.rubrica : .foglio)
                        .border(Color.oro)
                    }
                    .buttonStyle(Tasto())
                    .accessibilityLabel(String(m.lettere[i]))
                    .accessibilityAddTraits(usata ? .isSelected : [])
                }
            }
        }
        .dynamicTypeSize(...DynamicTypeSize.large) // spazio fisso
    }

    /// Un fatto da mettere in fila: toccandolo prende il numero successivo, toccandolo ancora lo perde.
    private func fatto(_ f: String) -> some View {
        let posto = sequenza.firstIndex(of: f).map { $0 + 1 }
        return Button {
            if posto == nil { sequenza.append(f) } else { sequenza.removeAll { $0 == f } }
            Suono.carta.suona()
        } label: {
            HStack(spacing: 8) {
                Text(posto.map(String.init) ?? "–")
                    .font(.evidenza)
                    .foregroundStyle(Color.foglio)
                    .frame(width: 28, height: 28)
                    .background(posto == nil ? Color.legno : Color.rubrica)
                Text(f).multilineTextAlignment(.leading)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 6)
            .frame(minHeight: 44)
            .background(Color.foglio)
            .border(Color.oro)
        }
        .buttonStyle(Tasto())
        .accessibilityLabel(f)
        .accessibilityValue(posto.map { String(localized: "Posto \($0)") } ?? String(localized: "Da ordinare"))
    }

    @ViewBuilder
    private var esito: some View {
        let accanto = testoGrande ? AnyLayout(VStackLayout(spacing: 10)) : AnyLayout(HStackLayout(spacing: 10))
        accanto {
            Pixel.sigillo(rotto: falsi > 0).frame(width: 104, height: 118)
            VStack(alignment: .leading, spacing: 8) {
                Text(rubricato: falsi == 0 ? String(localized: "**Cronaca fedele.** Nessun falso storico.") : String(localized: "**Falsi creati: \(falsi).** Ne resta la traccia."))
                Button(action: prosegui) {
                    Text("Prosegui")
                        .font(.goticoTasto)
                        .lineLimit(1).minimumScaleFactor(0.7)
                        .foregroundStyle(Color.foglio)
                        .frame(maxWidth: .infinity, minHeight: 46)
                        .background(Color.rubrica)
                        .border(Color.oro, width: 2)
                }
                .buttonStyle(Tasto(peso: .medium))
                .dynamicTypeSize(...DynamicTypeSize.xLarge) // spazio fisso
            }
        }
        ForEach(documenti) { d in
            let richiesta = d.portatore.richiesta
            Divider().overlay(Color.oro)
            Text("«\(richiesta.affermazione)»").font(.evidenza)
            switch richiesta.giusto {
            case .timbro(let t):
                Text(t.nome).font(.evidenza).foregroundStyle(t.colore)
            case .passi(let passi):
                ForEach(passi.map(livello.citazione).sorted(), id: \.self) { Text($0).font(.evidenza).foregroundStyle(Color.oltremare) }
            case .ordine(let fatti):
                ForEach(Array(fatti.enumerated()), id: \.offset) { Text("\($0 + 1). \($1)").font(.evidenza).foregroundStyle(Color.oltremare) }
            case .parola(let parola):
                Text(parola).font(.evidenza).foregroundStyle(Color.oltremare)
            }
            Text(richiesta.spiegazione)
        }
    }
}

/// Un foglio sul tavolo: si trascina dal titolo, il testo scorre.
struct Foglio<Contenuto: View>: View {
    let titolo: String
    let lettera: String?
    let tinta: Color
    let tavolo: CGSize
    @Binding var posizione: CGPoint
    let davanti: () -> Void
    let chiudi: () -> Void
    /// Resta fermo in fondo mentre il testo scorre.
    let piede: AnyView?
    @ViewBuilder let contenuto: Contenuto
    @State private var presa: CGPoint?

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                HStack(spacing: 8) {
                    if let lettera { Capolettera(lettera: lettera, lato: 36) }
                    Text(titolo).font(.evidenza).lineLimit(2).minimumScaleFactor(0.8).foregroundStyle(Color.rubrica)
                        .dynamicTypeSize(...DynamicTypeSize.xLarge)
                    Spacer(minLength: 0)
                }
                .contentShape(.rect)
                .gesture(trascina)
                .accessibilityElement(children: .combine)
                .accessibilityAddTraits(.isHeader)
                Button(action: chiudi) { Image(systemName: "xmark").dynamicTypeSize(...DynamicTypeSize.xLarge).frame(width: 44, height: 44) }
                    .buttonStyle(Tasto())
                    .accessibilityLabel("Riponi \(titolo)")
            }
            .padding(.leading, 8)
            .frame(height: 48)
            Color.oro.frame(height: 2)
            ScrollView {
                VStack(alignment: .leading, spacing: 10) { contenuto }
                    .font(.testo)
                    .dynamicTypeSize(...DynamicTypeSize.accessibility1) // oltre, in un foglio così stretto le parole si spezzano
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
            }
            .scrollIndicatorsFlash(onAppear: true) // fa capire che c'è altro da leggere
            if let piede {
                Color.oro.frame(height: 1)
                piede.padding(4)
            }
        }
        .foregroundStyle(Color.inchiostro)
        .background { tinta.shadow(color: .black.opacity(0.5), radius: 0, x: 4, y: 4) }
        .border(Color.inchiostro, width: 2)
        .simultaneousGesture(TapGesture().onEnded(davanti))
    }

    private var trascina: some Gesture {
        DragGesture(minimumDistance: 3, coordinateSpace: .global)
            .onChanged { v in
                if presa == nil { presa = posizione; davanti() }
                // il titolo resta sempre raggiungibile
                posizione = CGPoint(x: min(max(presa!.x + v.translation.width, -100), tavolo.width - 100),
                                    y: min(max(presa!.y + v.translation.height, 0), tavolo.height - 48))
            }
            .onEnded { _ in presa = nil }
    }
}
