import SwiftUI

extension EnvironmentValues {
    /// Il mondo in cui ci si trova: cambia la via, la mappa e i colori del banco.
    @Entry var tema = Tema.latino
}

extension Tema {
    var musica: String {
        switch self {
        case .latino: "musica"
        case .islam: "musica-islam"
        case .peste: "musica-peste"
        }
    }

    /// Il piano del tavolo.
    var tavolo: Color {
        switch self {
        case .latino: .legno
        case .islam: Color(red: 0.08, green: 0.25, blue: 0.27)
        case .peste: Color(red: 0.16, green: 0.15, blue: 0.16)
        }
    }

    /// Il cartello sotto il ritratto.
    var banco: Color {
        switch self {
        case .latino: .banco
        case .islam: Color(red: 0.42, green: 0.25, blue: 0.13)
        case .peste: Color(red: 0.33, green: 0.09, blue: 0.09)
        }
    }

    var figura: Figura {
        switch self {
        case .latino: .umanista
        case .islam: .cadi
        case .peste: .dottore
        }
    }
}

/// La scelta del mondo.
struct MondiView: View {
    let apri: (Mondo) -> Void
    let indietro: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Testata(titolo: String(localized: "Scegli il mondo"), indietro: indietro)
            GeometryReader { g in
                HStack(spacing: 16) {
                    ForEach(mondi) { m in Carta(mondo: m) { apri(m) } }
                }
                .padding(12)
                .frame(maxWidth: 900, maxHeight: 420)
                .frame(width: g.size.width, height: g.size.height)
            }
        }
        .background(Color.notte.ignoresSafeArea())
    }

    private struct Carta: View {
        let mondo: Mondo
        let apri: () -> Void
        @AppStorage private var risolti: Int

        init(mondo: Mondo, apri: @escaping () -> Void) {
            self.mondo = mondo
            self.apri = apri
            _risolti = AppStorage(wrappedValue: 0, mondo.chiave)
        }

        var body: some View {
            Button(action: apri) {
                VStack(spacing: 0) {
                    ZStack(alignment: .bottom) {
                        mondo.tema.tavolo
                        Via(inFila: 0).frame(height: 56).frame(maxHeight: .infinity, alignment: .top)
                        Pixel.ritratto(mondo.tema.figura).padding(.top, 14)
                    }
                    .environment(\.tema, mondo.tema)
                    .clipped()
                    Color.oro.frame(height: 2)
                    VStack(spacing: 2) {
                        Text(mondo.nome).font(.goticoNome).foregroundStyle(Color.rubrica).lineLimit(1).minimumScaleFactor(0.7)
                        Text(mondo.epoca).font(.nota).lineLimit(1).minimumScaleFactor(0.7)
                        Text(progresso).font(.etichetta).foregroundStyle(risolti >= mondo.livelli.count ? Color.verderame : .ocra)
                    }
                    .foregroundStyle(Color.inchiostro)
                    .dynamicTypeSize(...DynamicTypeSize.xLarge) // spazio fisso
                    .padding(8)
                    .frame(maxWidth: .infinity)
                    .background(Color.foglio)
                }
                .border(Color.oro, width: 3)
            }
            .buttonStyle(Tasto(peso: .medium))
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(mondo.nome). \(mondo.epoca)")
            .accessibilityValue(progresso)
            .accessibilityAddTraits(.isButton)
        }

        private var progresso: String { String(localized: "\(min(risolti, mondo.livelli.count)) livelli su \(mondo.livelli.count)") }
    }
}
