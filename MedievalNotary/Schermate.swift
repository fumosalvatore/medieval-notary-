import SwiftUI

/// Decide quale schermata mostrare.
struct GiocoView: View {
    private enum Schermata { case principale, impostazioni, credits, mondi, mappa(Mondo), livello(Mondo, Livello) }

    @State private var schermata = Schermata.principale

    private var tema: Tema {
        switch schermata {
        case .mappa(let m), .livello(let m, _): m.tema
        default: .latino
        }
    }

    var body: some View {
        contenuto
            .environment(\.tema, tema)
            .onChange(of: tema) { Musica.cambia(tema) }
    }

    @ViewBuilder
    private var contenuto: some View {
        switch schermata {
        case .principale:
            PrincipaleView(gioca: { vai(.mondi) }, impostazioni: { vai(.impostazioni) }, credits: { vai(.credits) })
        case .impostazioni:
            ImpostazioniView { vai(.principale) }
        case .credits:
            CreditsView { vai(.principale) }
        case .mondi:
            MondiView(apri: { vai(.mappa($0)) }, indietro: { vai(.principale) })
        case .mappa(let mondo):
            MappaView(mondo: mondo, apri: { vai(.livello(mondo, $0)) }, indietro: { vai(.mondi) })
        case .livello(let mondo, let livello):
            BancoView(livello: livello,
                      risolto: { segna(livello, in: mondo) },
                      prosegui: { vai(mondo.livelli.first { $0.id == livello.id + 1 }.map { .livello(mondo, $0) } ?? .mappa(mondo)) },
                      esci: { vai(.mappa(mondo)) })
                .id("\(mondo.id).\(livello.id)") // ogni livello comincia con il banco vuoto
        }
    }

    /// I livelli si risolvono in ordine: basta ricordare il più alto.
    private func segna(_ livello: Livello, in mondo: Mondo) {
        let prima = UserDefaults.standard.integer(forKey: mondo.chiave)
        UserDefaults.standard.set(max(prima, livello.id), forKey: mondo.chiave)
    }

    private func vai(_ s: Schermata) {
        schermata = s
        Suono.carta.suona()
    }
}

// MARK: Schermata principale

struct PrincipaleView: View {
    let gioca: () -> Void
    let impostazioni: () -> Void
    let credits: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Via(inFila: 5).frame(height: 60).ignoresSafeArea(edges: .horizontal)
                .overlay(alignment: .topTrailing) {
                    Button(action: impostazioni) {
                        Image(systemName: "gearshape.fill").font(.title2).foregroundStyle(Color.foglio)
                            .frame(width: 44, height: 44)
                            .background(Color.legno).border(Color.oro, width: 2)
                    }
                    .buttonStyle(Tasto())
                    .dynamicTypeSize(...DynamicTypeSize.large) // spazio fisso
                    .accessibilityLabel("Impostazioni")
                    .padding(8)
                }
            Spacer(minLength: 0)
            Text("Medieval Notary").font(.goticoTitolo).foregroundStyle(Color.oro).accessibilityAddTraits(.isHeader)
            Text("Non creare falsi storici").font(.testo).foregroundStyle(Color.foglio)
            Spacer(minLength: 0)
            HStack(spacing: 32) {
                quadrato("Inizia gioco", disegno: .timbro(.registrato), azione: gioca)
                quadrato("Credits", disegno: .libro, azione: credits)
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity)
        .background(Color.notte.ignoresSafeArea())
    }

    private func quadrato(_ titolo: LocalizedStringKey, disegno: Pixel, azione: @escaping () -> Void) -> some View {
        Button(action: azione) {
            VStack(spacing: 12) {
                // timbro e libro poggiano sulla stessa mensola: hanno pesi diversi e senza sembrano a due altezze
                VStack(spacing: 0) {
                    disegno.frame(width: 80, height: 80)
                    Color.legno.frame(width: 128, height: 5)
                    Color.notte.frame(width: 128, height: 2)
                }
                Text(titolo).font(.goticoTasto).foregroundStyle(Color.rubrica)
                    .lineLimit(1).minimumScaleFactor(0.6).padding(.horizontal, 8)
                    .frame(height: 38) // uguale per tutti: una scritta rimpicciolita non sposta il disegno
            }
            .dynamicTypeSize(...DynamicTypeSize.xxxLarge) // spazio fisso
            .frame(width: 176, height: 176)
            .background(Color.foglio)
            .border(Color.oro, width: 4)
            .padding(3)
            .border(Color.oro)
        }
        .buttonStyle(Tasto(peso: .medium))
    }
}

// MARK: Credits

struct CreditsView: View {
    let indietro: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Testata(titolo: String(localized: "Credits"), indietro: indietro)
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text(avvertenza)
                    ForEach(mondi) { m in
                        Text(m.nome).font(.goticoTasto).foregroundStyle(Color.rubrica).padding(.top, 16).accessibilityAddTraits(.isHeader)
                        ForEach(m.livelli) { l in
                            sezione("\(l.id). \(l.titolo)")
                            ForEach(l.documenti) { d in
                                Text(rubricato: "**\(d.id). \(d.titolo)**\n\(d.fonte)")
                            }
                        }
                    }
                    sezione(String(localized: "Il gioco"))
                    ForEach(creditiGioco, id: \.self) { Text(rubricato: $0) }
                }
                .font(.testo)
                .foregroundStyle(Color.inchiostro)
                .padding(20)
                .frame(maxWidth: 700, alignment: .leading)
                .background(Color.foglio)
                .border(Color.oro, width: 2)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
            }
        }
        .background(Color.legno.ignoresSafeArea())
    }

    private func sezione(_ titolo: String) -> some View {
        Text(titolo).font(.evidenza).foregroundStyle(Color.oltremare).padding(.top, 12).accessibilityAddTraits(.isHeader)
    }
}

/// Barra in alto con il ritorno e il titolo.
struct Testata: View {
    let titolo: String
    let indietro: () -> Void

    var body: some View {
        ZStack {
            Text(titolo).font(.goticoTasto).foregroundStyle(Color.foglio).accessibilityAddTraits(.isHeader)
            HStack {
                Button(action: indietro) {
                    Label("Indietro", systemImage: "chevron.left").font(.evidenza).foregroundStyle(Color.foglio)
                        .frame(minHeight: 44).contentShape(.rect)
                }
                .buttonStyle(Tasto())
                Spacer()
            }
        }
        .dynamicTypeSize(...DynamicTypeSize.xLarge)
        .padding(.horizontal, 8)
        .frame(height: 48)
        .background(Color.notte)
    }
}

// MARK: Mappa

struct MappaView: View {
    let mondo: Mondo
    let apri: (Livello) -> Void
    let indietro: () -> Void
    @AppStorage private var risolti: Int

    init(mondo: Mondo, apri: @escaping (Livello) -> Void, indietro: @escaping () -> Void) {
        self.mondo = mondo
        self.apri = apri
        self.indietro = indietro
        _risolti = AppStorage(wrappedValue: 0, mondo.chiave)
    }

    /// Tappe sulla carta, in frazioni della sua misura. È una carta di fantasia, non geografica.
    private var tappe: [CGPoint] { mondo.livelli.count == 3 ? Self.tre : Self.cinque }
    private static let tre = [CGPoint(x: 0.16, y: 0.62), CGPoint(x: 0.50, y: 0.28), CGPoint(x: 0.84, y: 0.62)]
    private static let cinque = [
        CGPoint(x: 0.10, y: 0.62), CGPoint(x: 0.30, y: 0.28), CGPoint(x: 0.50, y: 0.62), CGPoint(x: 0.70, y: 0.28), CGPoint(x: 0.90, y: 0.62),
    ]

    var body: some View {
        VStack(spacing: 0) {
            Testata(titolo: mondo.nome, indietro: indietro)
            GeometryReader { g in
                ZStack {
                    Carta(tappe: tappe, risolti: risolti)
                    ForEach(Array(zip(mondo.livelli, tappe)), id: \.0.id) { l, p in
                        tappa(l).position(x: p.x * g.size.width, y: p.y * g.size.height + 22)
                    }
                }
            }
        }
        .background(Color.notte.ignoresSafeArea())
    }

    private func tappa(_ l: Livello) -> some View {
        let aperto = l.id <= risolti + 1
        return Button { apri(l) } label: {
            VStack(spacing: 4) {
                ZStack {
                    Cera().fill(l.id <= risolti ? Color.verderame : aperto ? .rubrica : .legno)
                    if aperto {
                        Text("\(l.id)").font(.numero).foregroundStyle(Color.foglio)
                    } else {
                        Image(systemName: "lock.fill").font(.title2).foregroundStyle(Color.oro)
                    }
                }
                .frame(width: 64, height: 64)
                Text(l.titolo)
                    .font(.nota.bold())
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.inchiostro)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.foglio)
                    .border(Color.oro)
            }
            .frame(width: 136)
        }
        .buttonStyle(Tasto(peso: .medium, sbiadisce: false)) // sotto i sigilli chiusi si vedrebbe la strada
        .disabled(!aperto)
        .dynamicTypeSize(...DynamicTypeSize.xLarge) // spazio fisso
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Livello \(l.id): \(l.titolo)")
        .accessibilityValue(l.id <= risolti ? String(localized: "Risolto") : aperto ? String(localized: "Aperto") : String(localized: "Chiuso"))
        .accessibilityAddTraits(.isButton)
    }
}
