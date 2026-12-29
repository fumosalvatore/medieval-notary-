import SwiftUI

extension Color {
    static let notte = Color(red: 0.09, green: 0.07, blue: 0.06)
    static let legno = Color(red: 0.24, green: 0.16, blue: 0.10)
    static let banco = Color(red: 0.36, green: 0.36, blue: 0.24)
    static let pergamena = Color(red: 0.90, green: 0.82, blue: 0.66)
    static let foglio = Color(red: 0.97, green: 0.93, blue: 0.82)
    static let inchiostro = Color(red: 0.20, green: 0.13, blue: 0.08)
    static let rubrica = Color(red: 0.58, green: 0.10, blue: 0.08)
    static let oltremare = Color(red: 0.10, green: 0.20, blue: 0.45)
    static let oro = Color(red: 0.80, green: 0.62, blue: 0.22)
    static let verderame = Color(red: 0.13, green: 0.36, blue: 0.24)
    static let ocra = Color(red: 0.50, green: 0.31, blue: 0.04)
}

/// Due famiglie sole: il gotico per titoli brevi, nomi e tasti; un carattere con grazie per tutto ciò che si legge.
extension Font {
    static var goticoTitolo: Font { gotico(40, .largeTitle) }
    static var goticoTasto: Font { gotico(28, .title, semplice: .title3) }
    static var goticoLettera: Font { gotico(26, .title2) }
    static var goticoNome: Font { gotico(22, .title3, semplice: .headline) }

    static var evidenza: Font { system(.headline, design: accessibile ? .default : .serif) }
    static var testo: Font { accessibile ? system(.body) : system(.subheadline, design: .serif) }
    static var nota: Font { accessibile ? system(.subheadline) : system(.footnote, design: .serif) }
    static var etichetta: Font { system(.caption, design: accessibile ? .default : .serif).bold() }
    /// Le cifre del gotico non si leggono: l'uno sembra una lettera.
    static var numero: Font { system(.largeTitle, design: accessibile ? .default : .serif).bold() }

    /// Scelto nelle impostazioni: al posto del gotico e delle grazie, il carattere di sistema.
    static var accessibile: Bool { UserDefaults.standard.bool(forKey: Preferenza.font) }

    /// `semplice` è la misura del carattere di sistema, che è più largo del gotico.
    private static func gotico(_ misura: CGFloat, _ stile: TextStyle, semplice: TextStyle? = nil) -> Font {
        accessibile ? system(semplice ?? stile).bold() : .custom("Jacquard24-Regular", size: misura, relativeTo: stile)
    }
}

extension Text {
    /// Markdown con il grassetto in rosso, come le rubriche dei manoscritti.
    init(rubricato testo: String) {
        let opzioni = AttributedString.MarkdownParsingOptions(interpretedSyntax: .inlineOnlyPreservingWhitespace)
        var a = (try? AttributedString(markdown: testo, options: opzioni)) ?? AttributedString(testo)
        for run in a.runs where run.inlinePresentationIntent?.contains(.stronglyEmphasized) == true {
            a[run.range].foregroundColor = .rubrica
        }
        self.init(a)
    }
}

/// Lettera miniata su campo rosso e blu, con racemi d'oro. Solo decorativa.
/// Non in gotico: lì C ed E si confondono, e indizi e cassetti usano queste lettere.
struct Capolettera: View {
    let lettera: String
    var lato: CGFloat = 84

    var body: some View {
        Canvas { c, s in
            let l = s.width
            let campo = CGRect(origin: .zero, size: s)
            c.fill(Path(campo), with: .color(.oro))
            c.fill(Path(campo.insetBy(dx: l * 0.05, dy: l * 0.05)), with: .color(.oltremare))
            c.fill(Path(campo.insetBy(dx: l * 0.17, dy: l * 0.17)), with: .color(.rubrica))
            for (x, y) in [(0.0, 0.0), (1, 0), (0, 1), (1, 1)] {
                var angolo = c
                angolo.translateBy(x: x * l, y: y * l)
                angolo.scaleBy(x: x == 0 ? l : -l, y: y == 0 ? l : -l)
                angolo.stroke(racemo, with: .color(.oro), lineWidth: 0.014)
                for (fx, fy) in [(0.44, 0.10), (0.10, 0.44), (0.23, 0.23)] {
                    angolo.fill(Path(ellipseIn: CGRect(x: fx - 0.025, y: fy - 0.025, width: 0.05, height: 0.05)), with: .color(.foglio))
                }
            }
            c.draw(Text(lettera).font(.system(size: l * 0.68, weight: .black, design: .serif)).foregroundStyle(Color.foglio),
                   at: CGPoint(x: l / 2, y: l / 2))
        }
        .frame(width: lato, height: lato)
        .accessibilityHidden(true)
    }

    /// Un angolo di decorazione, in coordinate unitarie: due spirali simmetriche.
    private var racemo: Path {
        Path { p in
            for specchiato in [false, true] {
                for i in 0...60 {
                    let t = Double(i) / 60
                    let r = 0.13 * (1 - t * 0.85)
                    let a = .pi + t * 3.5 * .pi
                    let x = 0.30 + r * cos(a), y = 0.12 + r * sin(a) * 0.6
                    let punto = specchiato ? CGPoint(x: y, y: x) : CGPoint(x: x, y: y)
                    if i == 0 { p.move(to: punto) } else { p.addLine(to: punto) }
                }
            }
        }
    }
}

/// Una goccia di cera dal bordo irregolare: le tappe della mappa.
struct Cera: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            for i in 0..<180 {
                let a = Double(i) / 180 * 2 * .pi
                let r = rect.width / 2 * (0.93 + 0.04 * sin(5 * a) + 0.03 * sin(9 * a + 1))
                let punto = CGPoint(x: rect.midX + r * cos(a), y: rect.midY + r * sin(a))
                if i == 0 { p.move(to: punto) } else { p.addLine(to: punto) }
            }
            p.closeSubpath()
        }
    }
}

extension Giudizio {
    var colore: Color {
        switch self {
        case .fedele: .verderame
        case .debole: .ocra
        case .falso: .rubrica
        }
    }
}

extension Timbro {
    var nome: String {
        switch self {
        case .registrato: String(localized: "Registrato")
        case .respinto: String(localized: "Respinto")
        case .nonProvato: String(localized: "Non provato")
        }
    }

    var colore: Color {
        switch self {
        case .registrato: .verderame
        case .respinto: .rubrica
        case .nonProvato: .ocra
        }
    }
}

/// L'impronta del timbro sulla pagina.
struct Impronta: View {
    let testo: String
    let colore: Color

    var body: some View {
        Text(testo)
            .font(.goticoTasto)
            .foregroundStyle(colore)
            .padding(.horizontal, 14)
            .padding(.vertical, 4)
            .border(colore, width: 3)
            .padding(3)
            .border(colore)
            .rotationEffect(.degrees(-5))
            .padding(.vertical, 6)
    }
}
