import SwiftUI

/// Decide quale schermata mostrare.
struct GiocoView: View {
    private enum Schermata { case principale, impostazioni, credits, mappa, livello(Livello) }

    @State private var schermata = Schermata.principale
    /// Quanti livelli sono stati risolti, in ordine.
    @AppStorage("risolti") private var risolti = 0

    var body: some View {
        switch schermata {
        case .principale:
            PrincipaleView(gioca: { vai(.mappa) }, impostazioni: { vai(.impostazioni) }, credits: { vai(.credits) })
        case .impostazioni:
            ImpostazioniView { vai(.principale) }
        case .credits:
            CreditsView { vai(.principale) }
        case .mappa:
            MappaView(risolti: risolti, apri: { vai(.livello($0)) }, indietro: { vai(.principale) })
        case .livello(let livello):
            BancoView(livello: livello,
                      risolto: { risolti = max(risolti, livello.id) },
                      prosegui: { vai(livelli.first { $0.id == livello.id + 1 }.map(Schermata.livello) ?? .mappa) },
                      esci: { vai(.mappa) })
                .id(livello.id) // ogni livello comincia con il banco vuoto
        }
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
                quadrato("Inizia gioco", disegno: .timbro(.respinto), azione: gioca)
                quadrato("Credits", disegno: .libro, azione: credits)
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity)
        .background(Color.notte.ignoresSafeArea())
    }

    private func quadrato(_ titolo: String, disegno: Pixel, azione: @escaping () -> Void) -> some View {
        Button(action: azione) {
            VStack(spacing: 14) {
                disegno.frame(width: 80, height: 80)
                Text(titolo).font(.goticoTasto).foregroundStyle(Color.rubrica)
                    .lineLimit(1).minimumScaleFactor(0.6).padding(.horizontal, 8)
            }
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
            Testata(titolo: "Credits", indietro: indietro)
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text(avvertenza)
                    ForEach(livelli) { l in
                        sezione("\(l.id). \(l.titolo)")
                        ForEach(l.documenti) { d in
                            Text(rubricato: "**\(d.id). \(d.titolo)**\n\(d.fonte)")
                        }
                    }
                    sezione("Il gioco")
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
    let risolti: Int
    let apri: (Livello) -> Void
    let indietro: () -> Void

    /// Tappe sulla carta, in frazioni della sua misura. È una carta di fantasia, non geografica.
    private static let tappe = [
        CGPoint(x: 0.10, y: 0.62), CGPoint(x: 0.30, y: 0.28), CGPoint(x: 0.50, y: 0.62), CGPoint(x: 0.70, y: 0.28), CGPoint(x: 0.90, y: 0.62),
    ]

    var body: some View {
        VStack(spacing: 0) {
            Testata(titolo: "La via del notaio", indietro: indietro)
            GeometryReader { g in
                ZStack {
                    Carta(tappe: Self.tappe, risolti: risolti)
                    ForEach(Array(zip(livelli, Self.tappe)), id: \.0.id) { l, p in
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
        .accessibilityValue(l.id <= risolti ? "Risolto" : aperto ? "Aperto" : "Chiuso")
        .accessibilityAddTraits(.isButton)
    }
}
