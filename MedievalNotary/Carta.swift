import SwiftUI

/// Il mondo visto dall'alto, a inchiostro e acquerello: ogni mondo ha il suo paesaggio lungo la strada.
struct Carta: View {
    let tappe: [CGPoint]
    let risolti: Int
    @Environment(\.tema) private var tema

    var body: some View {
        Canvas { c, s in
            var caso = Caso(seme: 1440)
            prato(c, s, &caso)
            strada(c, s)

            switch tema {
            case .latino: campagna(c, s, &caso)
            case .islam: deserto(c, s, &caso)
            case .peste: contagio(c, s, &caso)
            }

            c.stroke(Path(CGRect(origin: .zero, size: s).insetBy(dx: 4, dy: 4)), with: .color(.oro), lineWidth: 3)
        }
        .accessibilityHidden(true)
    }

    /// Porta l'origine alla base della figura, in frazioni della carta. Le figure sono disegnate per 730 × 326 punti.
    private func qui(_ c: GraphicsContext, _ s: CGSize, _ x: CGFloat, _ y: CGFloat, _ scala: CGFloat = 1) -> GraphicsContext {
        let u = min(s.width / 730, s.height / 326) * scala
        var q = c
        q.translateBy(x: x * s.width, y: y * s.height)
        q.scaleBy(x: u, y: u)
        return q
    }

    // MARK: I tre paesaggi

    private func campagna(_ c: GraphicsContext, _ s: CGSize, _ caso: inout Caso) {
        // monti
        for (x, y, l, h) in [(0.045, 0.34, 74.0, 78.0), (0.125, 0.33, 84, 92), (0.075, 0.44, 88, 84), (0.155, 0.43, 58, 56), (0.025, 0.47, 52, 46)] {
            monte(qui(c, s, x, y), l, h, &caso)
        }
        nuvola(qui(c, s, 0.05, 0.13)); nuvola(qui(c, s, 0.15, 0.10, 0.8))

        // grano e casolari
        grano(qui(c, s, 0.445, 0.20), 70, 36, &caso)
        grano(qui(c, s, 0.565, 0.17), 60, 30, &caso)
        for x in [0.40, 0.418] { covone(qui(c, s, x, 0.30)) }
        casa(qui(c, s, 0.475, 0.38))
        casa(qui(c, s, 0.555, 0.36, 0.85))
        grano(qui(c, s, 0.82, 0.24), 52, 34, &caso)
        grano(qui(c, s, 0.97, 0.22), 54, 40, &caso)
        abbazia(qui(c, s, 0.90, 0.45))

        // boschi, dal fondo al davanti
        for (zona, quanti) in [(CGRect(x: 0.20, y: 0.155, width: 0.05, height: 0.08), 6), (CGRect(x: 0.355, y: 0.155, width: 0.025, height: 0.07), 4),
                               (CGRect(x: 0.205, y: 0.70, width: 0.20, height: 0.30), 34), (CGRect(x: 0.62, y: 0.155, width: 0.025, height: 0.04), 3)] {
            let alberi = (0..<quanti).map { _ in
                CGPoint(x: zona.minX + caso.tra(0, 1) * zona.width, y: zona.minY + caso.tra(0, 1) * zona.height)
            }
            for p in alberi.sorted(by: { $0.y < $1.y }) { abete(qui(c, s, p.x, p.y, caso.tra(0.8, 1.15)), &caso) }
        }

        // castello sulle rocce
        for (x, y, l, h) in [(0.655, 0.90, 60.0, 62.0), (0.755, 0.88, 74, 80)] { monte(qui(c, s, x, y), l, h, &caso) }
        castello(qui(c, s, 0.70, 0.965))
        monte(qui(c, s, 0.775, 0.99), 46, 34, &caso)
        monte(qui(c, s, 0.635, 0.99), 38, 24, &caso)

        // animali e orti
        maiale(qui(c, s, 0.05, 0.955)); maiale(qui(c, s, 0.125, 0.975, 0.85))
        cespuglio(qui(c, s, 0.175, 0.93)); cespuglio(qui(c, s, 0.585, 0.95)); cespuglio(qui(c, s, 0.835, 0.72, 0.9)); cespuglio(qui(c, s, 0.20, 0.56, 0.8))
        gallina(qui(c, s, 0.455, 0.955)); gallina(qui(c, s, 0.485, 0.975)); gallina(qui(c, s, 0.515, 0.95))
        grano(qui(c, s, 0.915, 0.975), 74, 24, &caso)
        covone(qui(c, s, 0.845, 0.97))
    }

    private func deserto(_ c: GraphicsContext, _ s: CGSize, _ caso: inout Caso) {
        // le piramidi vicino al Cairo
        piramide(qui(c, s, 0.10, 0.31), 92, 72, &caso)
        piramide(qui(c, s, 0.19, 0.34), 66, 50, &caso)
        piramide(qui(c, s, 0.035, 0.36), 46, 34, &caso)
        for (x, y) in [(0.265, 0.30), (0.285, 0.33), (0.36, 0.20), (0.64, 0.17), (0.655, 0.22), (0.965, 0.52), (0.03, 0.56)] { palma(qui(c, s, x, y, caso.tra(0.85, 1.1)), &caso) }
        dromedario(qui(c, s, 0.255, 0.16)); dromedario(qui(c, s, 0.305, 0.14, 0.9))
        moschea(qui(c, s, 0.83, 0.45))
        casaBianca(qui(c, s, 0.705, 0.40)); casaBianca(qui(c, s, 0.955, 0.42, 0.9))
        // il fiume attraversa l'oasi
        fiume(c, s)
        for (x, y) in [(0.30, 0.74), (0.33, 0.98), (0.405, 0.71), (0.43, 0.99), (0.565, 0.72), (0.60, 0.98), (0.655, 0.78), (0.685, 0.99)] { palma(qui(c, s, x, y, caso.tra(0.9, 1.2)), &caso) }
        casaBianca(qui(c, s, 0.355, 0.78)); casaBianca(qui(c, s, 0.63, 0.94, 0.9)); casaBianca(qui(c, s, 0.515, 0.70, 0.85))
        barca(qui(c, s, 0.46, 0.87)); barca(qui(c, s, 0.56, 0.86, 0.8))
        dromedario(qui(c, s, 0.05, 0.965)); dromedario(qui(c, s, 0.115, 0.975, 0.9)); dromedario(qui(c, s, 0.88, 0.97))
        cespuglio(qui(c, s, 0.20, 0.96, 0.8)); cespuglio(qui(c, s, 0.95, 0.96, 0.8)); cespuglio(qui(c, s, 0.76, 0.92, 0.7))
    }

    private func contagio(_ c: GraphicsContext, _ s: CGSize, _ caso: inout Caso) {
        mare(c, s)
        nave(qui(c, s, 0.075, 0.30)); nave(qui(c, s, 0.185, 0.20, 0.8)); nave(qui(c, s, 0.05, 0.13, 0.55))
        // la città chiusa
        monte(qui(c, s, 0.93, 0.34), 86, 74, &caso)
        castello(qui(c, s, 0.83, 0.47, 0.95))
        fumo(qui(c, s, 0.755, 0.20), &caso); fumo(qui(c, s, 0.905, 0.17), &caso)
        for (x, y) in [(0.36, 0.22), (0.625, 0.20), (0.665, 0.34), (0.265, 0.72), (0.745, 0.72), (0.97, 0.58), (0.03, 0.55)] { alberoMorto(qui(c, s, x, y, caso.tra(0.85, 1.15)), &caso) }
        // case segnate e cimitero
        casaSegnata(qui(c, s, 0.355, 0.78)); casaSegnata(qui(c, s, 0.42, 0.74, 0.85)); casaSegnata(qui(c, s, 0.30, 0.97, 0.9))
        for i in 0..<14 {
            croce(qui(c, s, 0.50 + CGFloat(i % 5) * 0.034 + caso.tra(-0.006, 0.006), 0.74 + CGFloat(i / 5) * 0.11, caso.tra(0.85, 1.1)), caso.tra(-7, 7))
        }
        carro(qui(c, s, 0.41, 0.955))
        alberoMorto(qui(c, s, 0.70, 0.97, 1.3), &caso)
        for (x, y) in [(0.47, 0.62), (0.56, 0.60), (0.60, 0.50), (0.33, 0.11), (0.68, 0.10)] { corvo(qui(c, s, x, y)) }
        for (x, y) in [(0.05, 0.95), (0.10, 0.975), (0.155, 0.945), (0.80, 0.96), (0.87, 0.975), (0.93, 0.95)] { topo(qui(c, s, x, y)) }
        nebbia(c, s, &caso)
    }

    // MARK: Terreno

    private func prato(_ c: GraphicsContext, _ s: CGSize, _ caso: inout Caso) {
        let (fondo, chiaro, scuro) = switch tema {
        case .latino: (Color(red: 0.70, green: 0.75, blue: 0.49), Color(red: 0.86, green: 0.87, blue: 0.68), Color(red: 0.55, green: 0.64, blue: 0.36))
        case .islam: (Color(red: 0.90, green: 0.77, blue: 0.54), Color(red: 0.98, green: 0.91, blue: 0.74), Color(red: 0.78, green: 0.58, blue: 0.33))
        case .peste: (Color(red: 0.42, green: 0.41, blue: 0.34), Color(red: 0.55, green: 0.52, blue: 0.42), Color(red: 0.25, green: 0.23, blue: 0.21))
        }
        c.fill(Path(CGRect(origin: .zero, size: s)), with: .color(fondo))
        // pennellate
        for i in 0..<170 {
            let x = caso.tra(-0.1, 1) * s.width, y = caso.tra(0, 1) * s.height, l = caso.tra(30, 130)
            let tratto = Path {
                $0.move(to: CGPoint(x: x, y: y))
                $0.addQuadCurve(to: CGPoint(x: x + l, y: y + caso.tra(-10, 6)), control: CGPoint(x: x + l / 2, y: y - caso.tra(2, 14)))
            }
            c.stroke(tratto, with: .color((i % 3 == 0 ? chiaro : scuro).opacity(0.22)), style: StrokeStyle(lineWidth: caso.tra(4, 15), lineCap: .round))
        }
        // dorsi delle colline e ciuffi d'erba
        for _ in 0..<16 {
            let x = caso.tra(0, 0.9) * s.width, y = caso.tra(0.1, 1) * s.height, l = caso.tra(50, 120)
            c.stroke(Path {
                $0.move(to: CGPoint(x: x, y: y))
                $0.addQuadCurve(to: CGPoint(x: x + l, y: y + 5), control: CGPoint(x: x + l * 0.45, y: y - l * 0.24))
            }, with: .color(.inchiostro.opacity(0.4)), style: StrokeStyle(lineWidth: 1, lineCap: .round))
        }
        for _ in 0..<(tema == .islam ? 40 : 130) {
            let x = caso.tra(0, 1) * s.width, y = caso.tra(0, 1) * s.height
            c.stroke(linea([(x - 2, y - 3), (x - 1, y), (x + 0.5, y - 4), (x + 1, y), (x + 3, y - 3)]), with: .color(.inchiostro.opacity(0.45)), lineWidth: 0.7)
        }
    }

    private func strada(_ c: GraphicsContext, _ s: CGSize) {
        let tratti = (1..<tappe.count).map { i in
            Path {
                let a = CGPoint(x: tappe[i - 1].x * s.width, y: tappe[i - 1].y * s.height), b = CGPoint(x: tappe[i].x * s.width, y: tappe[i].y * s.height)
                $0.move(to: a)
                $0.addCurve(to: b, control1: CGPoint(x: (a.x + b.x) / 2, y: a.y), control2: CGPoint(x: (a.x + b.x) / 2, y: b.y))
            }
        }
        let terra = switch tema {
        case .latino: Color(red: 0.85, green: 0.69, blue: 0.46)
        case .islam: Color(red: 0.97, green: 0.90, blue: 0.74)
        case .peste: Color(red: 0.62, green: 0.56, blue: 0.47)
        }
        for t in tratti { c.stroke(t, with: .color(.inchiostro), style: StrokeStyle(lineWidth: 15, lineCap: .round)) }
        for t in tratti { c.stroke(t, with: .color(terra), style: StrokeStyle(lineWidth: 12, lineCap: .round)) }
        // il cammino già fatto è segnato in rosso
        for t in tratti.prefix(risolti) { c.stroke(t, with: .color(.rubrica), style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [9, 8])) }
    }

    // MARK: Figure, con l'origine al centro della base

    private func monte(_ c: GraphicsContext, _ l: CGFloat, _ h: CGFloat, _ caso: inout Caso) {
        let cima = CGPoint(x: caso.tra(-0.08, 0.08) * l, y: -h)
        func fianco(_ verso: CGFloat) -> [CGPoint] {
            (1...5).map { i in
                let t = CGFloat(i) / 5
                return CGPoint(x: cima.x + (verso * l / 2 - cima.x) * pow(t, 1.15) + (i < 5 ? caso.tra(-3, 3) : 0), y: -h + h * t + (i < 5 ? caso.tra(-4, 4) : 0))
            }
        }
        let sinistra = fianco(-1), destra = fianco(1)
        let cresta = (1...5).map { i in CGPoint(x: cima.x + caso.tra(-1, 1) * l * 0.07 + CGFloat(i) * l * 0.02, y: -h + h * CGFloat(i) / 5 * 0.98) }
        let sagoma = Path { $0.addLines(sinistra.reversed() + [cima] + destra); $0.closeSubpath() }
        c.fill(sagoma, with: .color(Color(red: 0.62, green: 0.63, blue: 0.59)))
        c.fill(Path { $0.addLines([cima] + destra + cresta.reversed()); $0.closeSubpath() }, with: .color(Color(red: 0.40, green: 0.42, blue: 0.41)))
        c.stroke(Path { $0.addLines([cima] + cresta) }, with: .color(.notte), lineWidth: 1)
        // tratteggio che scende dalla cima
        for i in 0..<Int(l / 5) {
            let t = caso.tra(0.2, 0.8), lato: CGFloat = i % 3 == 0 ? -1 : 1
            let x = cima.x + lato * l / 2 * t * caso.tra(0.25, 0.85), y = -h + h * t
            c.stroke(linea([(x, y), (x + lato * caso.tra(1, 4), y + h * caso.tra(0.08, 0.18))]), with: .color(.notte.opacity(0.7)), lineWidth: 0.8)
        }
        c.stroke(sagoma, with: .color(.notte), style: StrokeStyle(lineWidth: 1.6, lineJoin: .round))
    }

    private func abete(_ c: GraphicsContext, _ caso: inout Caso) {
        c.fill(Path(CGRect(x: -1.5, y: -7, width: 3, height: 7)), with: .color(.notte))
        var destra: [CGPoint] = [], sinistra: [CGPoint] = []
        for i in 1...4 {
            let y = -38 + CGFloat(i) * 8.3, l = 2.5 + CGFloat(i) * 2.6
            destra += [CGPoint(x: l + caso.tra(-1, 1), y: y + caso.tra(-1, 1)), CGPoint(x: l * 0.45, y: y - 1.5)]
            sinistra += [CGPoint(x: -l + caso.tra(-1, 1), y: y + caso.tra(-1, 1)), CGPoint(x: -l * 0.45, y: y - 1.5)]
        }
        let chioma = Path { $0.addLines([CGPoint(x: 0, y: -40)] + destra + sinistra.reversed()); $0.closeSubpath() }
        let tono = caso.tra(-0.04, 0.05)
        c.fill(chioma, with: .color(Color(red: 0.25 + tono, green: 0.39 + tono, blue: 0.21 + tono)))
        for _ in 0..<5 {
            let y = caso.tra(-28, -8), x = caso.tra(-0.5, 0.5) * (y + 38) * 0.4
            c.stroke(linea([(x, y), (x + 2, y + 4)]), with: .color(.notte.opacity(0.7)), lineWidth: 0.8)
        }
        c.stroke(chioma, with: .color(.notte), style: StrokeStyle(lineWidth: 1.1, lineJoin: .round))
    }

    private func grano(_ c: GraphicsContext, _ l: CGFloat, _ h: CGFloat, _ caso: inout Caso) {
        let campo = Path {
            $0.addLines(stride(from: -l / 2, through: l / 2, by: 3).map { CGPoint(x: $0 + 3, y: -h + caso.tra(-3, 1)) }
                + stride(from: l / 2, through: -l / 2, by: -3).map { CGPoint(x: $0, y: caso.tra(-1, 3)) })
            $0.closeSubpath()
        }
        c.fill(campo, with: .color(Color(red: 0.89, green: 0.70, blue: 0.27)))
        for i in 0..<Int(l * h / 14) {
            let x = caso.tra(-0.48, 0.48) * l, y = caso.tra(-0.95, 0) * h
            c.stroke(linea([(x, y), (x + caso.tra(-1.5, 1.5), y - caso.tra(3, 7))]),
                     with: .color(i % 3 == 0 ? Color(red: 0.98, green: 0.86, blue: 0.48) : Color(red: 0.66, green: 0.42, blue: 0.10)), lineWidth: 0.8)
        }
        c.stroke(campo, with: .color(Color(red: 0.42, green: 0.26, blue: 0.08)), style: StrokeStyle(lineWidth: 1, lineJoin: .round))
    }

    private func covone(_ c: GraphicsContext) {
        sagoma(c, [(-6, 0), (-1.5, -11), (-4, -16), (0, -14), (4, -16), (1.5, -11), (6, 0)], Color(red: 0.89, green: 0.70, blue: 0.27))
        for x in [-2.5, 0, 2.5] { c.stroke(linea([(x * 0.4, -10), (x, -1)]), with: .color(.ocra), lineWidth: 0.7) }
        c.stroke(linea([(-2, -11), (2, -11)]), with: .color(.rubrica), lineWidth: 1.4)
    }

    private func casa(_ c: GraphicsContext) {
        sagoma(c, [(-22, -13), (22, -13), (22, 0), (-22, 0)], Color(red: 0.42, green: 0.29, blue: 0.18))
        for y in [-9.0, -4.5] { c.stroke(linea([(-22, y), (22, y)]), with: .color(.notte.opacity(0.6)), lineWidth: 0.7) }
        sagoma(c, [(-4, -11), (4, -11), (4, 0), (-4, 0)], .notte)
        for x in [-15.0, 11] { sagoma(c, [(x, -10), (x + 5, -10), (x + 5, -5), (x, -5)], .notte) }
        sagoma(c, [(-27, -11), (-19, -31), (19, -31), (27, -11), (18, -9), (9, -11), (0, -9), (-9, -11), (-18, -9)], Color(red: 0.88, green: 0.66, blue: 0.38))
        for i in 0..<14 {
            let x = -20 + CGFloat(i) * 3, y = -27 + CGFloat(i * 5 % 12)
            c.stroke(linea([(x, y), (x + (x > 0 ? 1.5 : -1.5), y + 5)]), with: .color(Color(red: 0.50, green: 0.30, blue: 0.12)), lineWidth: 0.8)
        }
    }

    private func abbazia(_ c: GraphicsContext) {
        // navata a destra, torre a sinistra
        muro(c, CGRect(x: -6, y: -50, width: 50, height: 50))
        sagoma(c, [(-8, -48), (4, -74), (36, -74), (48, -48)], .tegola)
        for x in stride(from: 6.0, through: 36, by: 6) { c.stroke(linea([(x, -73), (x + (x - 20) * 0.35, -49)]), with: .color(.notte.opacity(0.6)), lineWidth: 0.8) }
        for x in [14.0, 25, 36] { finestra(c, x, -28, 5, 14) }
        sagoma(c, [(44, -26), (52, 0), (44, 0)], .pietra)
        muro(c, CGRect(x: -32, y: -98, width: 32, height: 98))
        sagoma(c, [(-35, -96), (-16, -126), (3, -96)], .tegola)
        for x in [-24.0, -16, -8] { finestra(c, x, -80, 4, 11) }
        finestra(c, -16, -52, 5, 12)
        finestra(c, -16, 0, 10, 18)
        c.stroke(linea([(-16, -126), (-16, -138)]), with: .color(.notte), lineWidth: 1.6)
        c.stroke(linea([(-20, -134), (-12, -134)]), with: .color(.notte), lineWidth: 1.6)
    }

    private func castello(_ c: GraphicsContext) {
        muro(c, CGRect(x: -38, y: -48, width: 76, height: 48))
        merli(c, da: -38, a: 38, y: -48)
        muro(c, CGRect(x: -17, y: -96, width: 34, height: 96))
        merli(c, da: -19, a: 19, y: -96)
        sagoma(c, [(-14, -101), (0, -126), (14, -101)], .tegola)
        for (x, h) in [(-38.0, 74.0), (38, 66)] {
            muro(c, CGRect(x: x - 10, y: -h, width: 20, height: h))
            sagoma(c, [(x - 13, -h), (x, -h - 24), (x + 13, -h)], .tegola)
            finestra(c, x, -h + 24, 4, 10)
            finestra(c, x, -22, 4, 10)
        }
        for x in [-7.0, 7] { finestra(c, x, -68, 5, 13) }
        finestra(c, 0, 0, 15, 26)
        c.stroke(linea([(0, -126), (0, -136)]), with: .color(.notte), lineWidth: 1.2)
        sagoma(c, [(0, -136), (13, -132.5), (0, -129)], .rubrica)
    }

    private func maiale(_ c: GraphicsContext) {
        let rosa = Color(red: 0.90, green: 0.60, blue: 0.54)
        for x in [-7.0, -3, 4, 8] { c.stroke(linea([(x, -5), (x, 0)]), with: .color(.notte), lineWidth: 2) }
        for r in [CGRect(x: -11, y: -14, width: 22, height: 11), CGRect(x: 7, y: -14, width: 10, height: 9)] {
            c.fill(Path(ellipseIn: r), with: .color(rosa))
            c.stroke(Path(ellipseIn: r), with: .color(.notte), lineWidth: 1)
        }
        sagoma(c, [(9, -13), (9, -17), (13, -13)], rosa)
        c.fill(Path(ellipseIn: CGRect(x: 12.5, y: -11, width: 1.6, height: 1.6)), with: .color(.notte))
        c.stroke(linea([(-11, -10), (-14, -13), (-12, -14)]), with: .color(.notte), lineWidth: 1)
    }

    private func gallina(_ c: GraphicsContext) {
        for x in [-1.0, 2] { c.stroke(linea([(x, -4), (x, 0)]), with: .color(.notte), lineWidth: 0.9) }
        sagoma(c, [(-8, -11), (-3, -8), (2, -9), (4, -14), (7, -13), (6, -7), (2, -3), (-4, -3)], Color(red: 0.80, green: 0.47, blue: 0.25))
        sagoma(c, [(4, -14), (5, -16.5), (7, -13)], .rubrica)
        sagoma(c, [(7, -12.5), (9.5, -11.5), (7, -11)], .oro)
    }

    private func cespuglio(_ c: GraphicsContext) {
        let bolle = [CGRect(x: -12, y: -9, width: 12, height: 10), CGRect(x: 0, y: -9, width: 12, height: 10), CGRect(x: -7, y: -15, width: 14, height: 13)]
        for r in bolle { c.stroke(Path(ellipseIn: r), with: .color(.notte), lineWidth: 2) }
        for r in bolle { c.fill(Path(ellipseIn: r), with: .color(Color(red: 0.51, green: 0.61, blue: 0.31))) }
    }

    private func nuvola(_ c: GraphicsContext) {
        let bolle = [CGRect(x: -20, y: -7, width: 18, height: 8), CGRect(x: 2, y: -7, width: 20, height: 8), CGRect(x: -11, y: -13, width: 22, height: 14)]
        for r in bolle { c.stroke(Path(ellipseIn: r), with: .color(.notte), lineWidth: 1.6) }
        for r in bolle { c.fill(Path(ellipseIn: r), with: .color(Color(red: 0.93, green: 0.93, blue: 0.88))) }
    }

    // MARK: Figure delle terre dell'Islam

    private func piramide(_ c: GraphicsContext, _ l: CGFloat, _ h: CGFloat, _ caso: inout Caso) {
        sagoma(c, [(-l / 2, 0), (0, -h), (l * 0.18, 0)], Color(red: 0.93, green: 0.78, blue: 0.48))
        sagoma(c, [(0, -h), (l / 2, -h * 0.06), (l * 0.18, 0)], Color(red: 0.66, green: 0.47, blue: 0.26))
        for i in 1..<Int(h / 7) {
            let t = CGFloat(i) * 7 / h, x = -l / 2 * t + caso.tra(2, 10) * t
            c.stroke(linea([(x, -h + h * t), (x + l * 0.3 * t, -h + h * t)]), with: .color(.inchiostro.opacity(0.45)), lineWidth: 0.7)
        }
    }

    private func palma(_ c: GraphicsContext, _ caso: inout Caso) {
        let piega = caso.tra(-4, 4)
        c.stroke(Path { $0.move(to: .zero); $0.addQuadCurve(to: CGPoint(x: piega, y: -28), control: CGPoint(x: -piega, y: -14)) }, with: .color(.notte), style: StrokeStyle(lineWidth: 4.6, lineCap: .round))
        c.stroke(Path { $0.move(to: .zero); $0.addQuadCurve(to: CGPoint(x: piega, y: -28), control: CGPoint(x: -piega, y: -14)) }, with: .color(Color(red: 0.55, green: 0.36, blue: 0.20)), style: StrokeStyle(lineWidth: 2.6, lineCap: .round))
        for (dx, dy) in [(-15.0, 3.0), (15, 3), (-13, -6), (13, -6), (-5, -13), (6, -13), (-9, 9), (9, 9)] {
            let foglia = Path {
                $0.move(to: CGPoint(x: piega, y: -28))
                $0.addQuadCurve(to: CGPoint(x: piega + dx, y: -28 + dy), control: CGPoint(x: piega + dx * 0.6, y: -34 + dy * 0.3))
                $0.addQuadCurve(to: CGPoint(x: piega, y: -28), control: CGPoint(x: piega + dx * 0.5, y: -27 + dy * 0.6))
            }
            c.fill(foglia, with: .color(Color(red: 0.32, green: 0.48, blue: 0.24)))
            c.stroke(foglia, with: .color(.notte), lineWidth: 0.9)
        }
    }

    private func cupola(_ c: GraphicsContext, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ colore: Color) {
        let p = Path {
            $0.move(to: CGPoint(x: x - r, y: y))
            $0.addCurve(to: CGPoint(x: x, y: y - r * 1.55), control1: CGPoint(x: x - r * 1.25, y: y - r * 0.8), control2: CGPoint(x: x - r * 0.35, y: y - r * 1.15))
            $0.addCurve(to: CGPoint(x: x + r, y: y), control1: CGPoint(x: x + r * 0.35, y: y - r * 1.15), control2: CGPoint(x: x + r * 1.25, y: y - r * 0.8))
            $0.closeSubpath()
        }
        c.fill(p, with: .color(colore))
        c.stroke(p, with: .color(.notte), lineWidth: 1.3)
        c.stroke(linea([(x, y - r * 1.55), (x, y - r * 1.55 - 7)]), with: .color(.oro), lineWidth: 1.8)
    }

    private func moschea(_ c: GraphicsContext) {
        let turchese = Color(red: 0.17, green: 0.50, blue: 0.50), calce = Color(red: 0.93, green: 0.87, blue: 0.74)
        func parete(_ r: CGRect) { c.fill(Path(r), with: .color(calce)); c.stroke(Path(r), with: .color(.notte), lineWidth: 1.4) }
        for x in [-56.0, 56] {
            parete(CGRect(x: x - 6, y: -92, width: 12, height: 92))
            parete(CGRect(x: x - 9, y: -70, width: 18, height: 5))
            cupola(c, x, -92, 6, turchese)
            finestra(c, x, -78, 4, 8)
        }
        parete(CGRect(x: -46, y: -40, width: 92, height: 40))
        parete(CGRect(x: -22, y: -56, width: 44, height: 16))
        cupola(c, 0, -56, 23, turchese)
        cupola(c, -34, -40, 9, turchese); cupola(c, 34, -40, 9, turchese)
        finestra(c, 0, 0, 16, 27)
        for x in [-34.0, -20, 20, 34] { finestra(c, x, -10, 7, 15) }
        for x in stride(from: -44.0, to: 44, by: 8) { sagoma(c, [(x, -36), (x + 4, -32), (x + 8, -36)], .oltremare) }
    }

    private func casaBianca(_ c: GraphicsContext) {
        let calce = Color(red: 0.95, green: 0.90, blue: 0.79)
        sagoma(c, [(-17, -20), (17, -20), (17, 0), (-17, 0)], calce)
        sagoma(c, [(1, -31), (17, -31), (17, -20), (1, -20)], calce)
        sagoma(c, [(17, -31), (22, -28), (22, 0), (17, 0)], Color(red: 0.72, green: 0.58, blue: 0.42))
        finestra(c, -8, 0, 7, 12); finestra(c, 8, -5, 4, 8); finestra(c, 9, -23, 3.5, 5)
        c.stroke(linea([(-17, -20), (-17, -23), (1, -23)]), with: .color(.notte), lineWidth: 1.1)
    }

    private func dromedario(_ c: GraphicsContext) {
        let pelo = Color(red: 0.76, green: 0.54, blue: 0.31)
        for x in [-9.0, -5, 5, 9] { c.stroke(linea([(x, -11), (x, 0)]), with: .color(.notte), lineWidth: 1.8) }
        sagoma(c, [(-13, -9), (-13, -16), (-6, -18), (-1, -25), (5, -18), (11, -16), (15, -20), (16, -28), (23, -28), (23, -24), (19, -23), (17, -14), (12, -9)], pelo)
        sagoma(c, [(-5, -18), (-1, -25.5), (4, -18.5), (4, -11), (-5, -11)], .rubrica)
        c.stroke(linea([(-13, -15), (-16, -9)]), with: .color(.notte), lineWidth: 1.1)
    }

    private func barca(_ c: GraphicsContext) {
        sagoma(c, [(-17, -5), (18, -7), (12, 1), (-11, 1)], Color(red: 0.45, green: 0.29, blue: 0.17))
        c.stroke(linea([(-2, -5), (-2, -28)]), with: .color(.notte), lineWidth: 1.5)
        sagoma(c, [(-12, -12), (7, -36), (10, -9)], .foglio)
    }

    private func fiume(_ c: GraphicsContext, _ s: CGSize) {
        let letto = Path {
            $0.move(to: CGPoint(x: s.width * 0.27, y: s.height * 0.87))
            $0.addCurve(to: CGPoint(x: s.width * 0.73, y: s.height * 0.85), control1: CGPoint(x: s.width * 0.42, y: s.height * 0.74), control2: CGPoint(x: s.width * 0.56, y: s.height * 0.98))
        }
        let u = min(s.width / 730, s.height / 326)
        c.stroke(letto, with: .color(Color(red: 0.55, green: 0.64, blue: 0.33)), style: StrokeStyle(lineWidth: 46 * u, lineCap: .round))
        c.stroke(letto, with: .color(.inchiostro), style: StrokeStyle(lineWidth: 27 * u, lineCap: .round))
        c.stroke(letto, with: .color(Color(red: 0.27, green: 0.56, blue: 0.63)), style: StrokeStyle(lineWidth: 24 * u, lineCap: .round))
        c.stroke(letto, with: .color(.white.opacity(0.45)), style: StrokeStyle(lineWidth: 1.4, lineCap: .round, dash: [12, 16]))
    }

    // MARK: Figure della peste

    private func mare(_ c: GraphicsContext, _ s: CGSize) {
        let acqua = Path {
            $0.move(to: .zero)
            $0.addLine(to: CGPoint(x: s.width * 0.29, y: 0))
            $0.addCurve(to: CGPoint(x: 0, y: s.height * 0.44), control1: CGPoint(x: s.width * 0.27, y: s.height * 0.32), control2: CGPoint(x: s.width * 0.13, y: s.height * 0.36))
            $0.closeSubpath()
        }
        c.fill(acqua, with: .color(Color(red: 0.17, green: 0.25, blue: 0.29)))
        c.stroke(acqua, with: .color(.notte), lineWidth: 2)
        for i in 0..<9 {
            let y = s.height * (0.05 + 0.04 * CGFloat(i)), x = s.width * (0.02 + 0.07 * CGFloat(i * 5 % 3))
            guard x + 40 < s.width * 0.25 - y * 0.35 else { continue }
            c.stroke(Path { $0.move(to: CGPoint(x: x, y: y)); $0.addQuadCurve(to: CGPoint(x: x + 16, y: y), control: CGPoint(x: x + 8, y: y - 5)); $0.addQuadCurve(to: CGPoint(x: x + 32, y: y), control: CGPoint(x: x + 24, y: y - 5)) }, with: .color(.white.opacity(0.25)), lineWidth: 1)
        }
    }

    private func nave(_ c: GraphicsContext) {
        sagoma(c, [(-30, -14), (-24, -9), (20, -9), (31, -18), (24, 3), (-22, 3)], Color(red: 0.28, green: 0.19, blue: 0.14))
        for (x, h) in [(-10.0, 44.0), (11, 36)] {
            c.stroke(linea([(x, -9), (x, -h - 6)]), with: .color(.notte), lineWidth: 2)
            // vele strappate
            sagoma(c, [(x - 10, -h), (x + 10, -h), (x + 12, -17), (x + 6, -21), (x + 2, -15), (x - 4, -20), (x - 11, -16)], Color(red: 0.58, green: 0.54, blue: 0.47))
        }
        sagoma(c, [(-10, -50), (2, -47), (-10, -44)], .notte)
    }

    private func alberoMorto(_ c: GraphicsContext, _ caso: inout Caso) {
        func ramo(_ x: CGFloat, _ y: CGFloat, _ angolo: CGFloat, _ l: CGFloat, _ spessore: CGFloat, _ caso: inout Caso) {
            let a = x + cos(angolo) * l, b = y + sin(angolo) * l
            c.stroke(linea([(x, y), (a, b)]), with: .color(.notte), style: StrokeStyle(lineWidth: spessore, lineCap: .round))
            guard spessore > 0.9 else { return }
            ramo(a, b, angolo - caso.tra(0.3, 0.8), l * caso.tra(0.6, 0.75), spessore * 0.62, &caso)
            ramo(a, b, angolo + caso.tra(0.3, 0.8), l * caso.tra(0.6, 0.75), spessore * 0.62, &caso)
        }
        ramo(0, 0, -.pi / 2 + caso.tra(-0.12, 0.12), 14, 4.2, &caso)
    }

    private func casaSegnata(_ c: GraphicsContext) {
        sagoma(c, [(-19, -20), (19, -20), (19, 0), (-19, 0)], Color(red: 0.42, green: 0.38, blue: 0.33))
        sagoma(c, [(-24, -18), (-3, -39), (3, -39), (24, -18)], Color(red: 0.23, green: 0.19, blue: 0.18))
        sagoma(c, [(-6, -15), (6, -15), (6, 0), (-6, 0)], Color(red: 0.27, green: 0.18, blue: 0.13))
        c.stroke(linea([(0, -13), (0, -2)]), with: .color(Color(red: 0.75, green: 0.12, blue: 0.10)), lineWidth: 2.4)
        c.stroke(linea([(-4, -9), (4, -9)]), with: .color(Color(red: 0.75, green: 0.12, blue: 0.10)), lineWidth: 2.4)
        for x in [-13.0, 13] {
            c.stroke(linea([(x - 3, -13), (x + 3, -6)]), with: .color(.notte), lineWidth: 1.8)
            c.stroke(linea([(x + 3, -13), (x - 3, -6)]), with: .color(.notte), lineWidth: 1.8)
        }
    }

    private func croce(_ c: GraphicsContext, _ gradi: CGFloat) {
        var q = c
        q.rotate(by: .degrees(gradi))
        q.fill(Path(ellipseIn: CGRect(x: -8, y: -2.5, width: 16, height: 6)), with: .color(Color(red: 0.26, green: 0.21, blue: 0.17)))
        sagoma(q, [(-1.6, 0), (-1.6, -10), (-6, -10), (-6, -13), (-1.6, -13), (-1.6, -18), (1.6, -18), (1.6, -13), (6, -13), (6, -10), (1.6, -10), (1.6, 0)], Color(red: 0.60, green: 0.56, blue: 0.50))
    }

    private func carro(_ c: GraphicsContext) {
        sagoma(c, [(-14, -16), (-7, -21), (2, -18), (10, -21), (15, -16)], Color(red: 0.72, green: 0.68, blue: 0.60)) // un telo pietoso
        sagoma(c, [(-18, -16), (18, -16), (15, -8), (-15, -8)], Color(red: 0.36, green: 0.25, blue: 0.17))
        c.stroke(linea([(18, -13), (30, -8)]), with: .color(.notte), lineWidth: 2)
        for x in [-9.0, 9] {
            let ruota = Path(ellipseIn: CGRect(x: x - 6.5, y: -12, width: 13, height: 13))
            c.stroke(ruota, with: .color(.notte), lineWidth: 2.4)
            c.stroke(linea([(x - 6, -5.5), (x + 6, -5.5)]), with: .color(.notte), lineWidth: 1)
            c.stroke(linea([(x, -11.5), (x, 0.5)]), with: .color(.notte), lineWidth: 1)
        }
    }

    private func corvo(_ c: GraphicsContext) {
        c.stroke(Path { $0.move(to: CGPoint(x: -9, y: -3)); $0.addQuadCurve(to: .zero, control: CGPoint(x: -4, y: -8)); $0.addQuadCurve(to: CGPoint(x: 9, y: -3), control: CGPoint(x: 4, y: -8)) },
                 with: .color(.notte), style: StrokeStyle(lineWidth: 2.2, lineCap: .round))
    }

    private func topo(_ c: GraphicsContext) {
        let corpo = Path { $0.move(to: CGPoint(x: -8, y: 0)); $0.addQuadCurve(to: CGPoint(x: 10, y: -1), control: CGPoint(x: -2, y: -15)); $0.closeSubpath() }
        c.fill(corpo, with: .color(Color(red: 0.24, green: 0.20, blue: 0.19)))
        c.stroke(corpo, with: .color(.notte), lineWidth: 1)
        c.stroke(Path { $0.move(to: CGPoint(x: -8, y: -1)); $0.addQuadCurve(to: CGPoint(x: -19, y: -4), control: CGPoint(x: -14, y: 4)) }, with: .color(Color(red: 0.62, green: 0.44, blue: 0.40)), lineWidth: 1.2)
        c.fill(Path(ellipseIn: CGRect(x: 4.5, y: -5, width: 1.8, height: 1.8)), with: .color(Color(red: 0.85, green: 0.20, blue: 0.15)))
    }

    private func fumo(_ c: GraphicsContext, _ caso: inout Caso) {
        for i in 0..<9 {
            let r = 4 + CGFloat(i) * 1.7
            c.fill(Path(ellipseIn: CGRect(x: CGFloat(i) * 2.4 + caso.tra(-3, 3) - r, y: -CGFloat(i) * 5 - r, width: r * 2, height: r * 1.6)), with: .color(Color(red: 0.16, green: 0.14, blue: 0.15).opacity(0.42 - Double(i) * 0.035)))
        }
    }

    private func nebbia(_ c: GraphicsContext, _ s: CGSize, _ caso: inout Caso) {
        for _ in 0..<12 {
            let l = s.width * caso.tra(0.2, 0.45), h = s.height * caso.tra(0.04, 0.09)
            c.fill(Path(ellipseIn: CGRect(x: caso.tra(-0.1, 0.9) * s.width, y: caso.tra(0.05, 0.95) * s.height, width: l, height: h)), with: .color(Color(red: 0.72, green: 0.72, blue: 0.62).opacity(0.13)))
        }
        c.fill(Path(CGRect(origin: .zero, size: s)), with: .radialGradient(Gradient(colors: [.clear, .black.opacity(0.42)]), center: CGPoint(x: s.width / 2, y: s.height / 2), startRadius: s.height * 0.5, endRadius: s.width * 0.62))
    }

    // MARK: Pezzi

    private func muro(_ c: GraphicsContext, _ r: CGRect) {
        c.fill(Path(r), with: .color(.pietra))
        c.fill(Path(CGRect(x: r.maxX - r.width * 0.3, y: r.minY, width: r.width * 0.3, height: r.height)), with: .color(.notte.opacity(0.18)))
        // qualche pietra a vista
        for i in 0..<Int(r.width * r.height / 110) {
            let x = r.minX + 2 + CGFloat(i * 37 % 100) / 100 * (r.width - 8), y = r.minY + 4 + CGFloat(i * 61 % 100) / 100 * (r.height - 8)
            c.stroke(Path(roundedRect: CGRect(x: x, y: y, width: 4.5, height: 2), cornerRadius: 1), with: .color(.notte.opacity(0.5)), lineWidth: 0.6)
        }
        c.stroke(Path(r), with: .color(.notte), lineWidth: 1.4)
    }

    private func merli(_ c: GraphicsContext, da: CGFloat, a: CGFloat, y: CGFloat) {
        for x in stride(from: da, to: a - 2, by: 7.6) { sagoma(c, [(x, y), (x, y - 5), (x + 4.5, y - 5), (x + 4.5, y)], .pietra) }
    }

    /// Una finestra ad arco, o una porta, con la base in `y`.
    private func finestra(_ c: GraphicsContext, _ x: CGFloat, _ y: CGFloat, _ l: CGFloat, _ h: CGFloat) {
        c.fill(Path(roundedRect: CGRect(x: x - l / 2, y: y - h, width: l, height: h), cornerRadii: .init(topLeading: l / 2, topTrailing: l / 2)), with: .color(.notte))
    }

    private func sagoma(_ c: GraphicsContext, _ punti: [(CGFloat, CGFloat)], _ colore: Color) {
        var p = linea(punti)
        p.closeSubpath()
        c.fill(p, with: .color(colore))
        c.stroke(p, with: .color(.notte), style: StrokeStyle(lineWidth: 1.2, lineJoin: .round))
    }

    private func linea(_ punti: [(CGFloat, CGFloat)]) -> Path {
        Path { $0.addLines(punti.map { CGPoint(x: $0.0, y: $0.1) }) }
    }

    /// Numeri sparsi ma sempre uguali: la carta non cambia da una volta all'altra.
    private struct Caso {
        var seme: UInt64

        mutating func tra(_ a: CGFloat, _ b: CGFloat) -> CGFloat {
            seme = seme &* 6364136223846793005 &+ 1442695040888963407
            return a + (b - a) * CGFloat(seme >> 40) / CGFloat(1 << 24)
        }
    }
}

private extension Color {
    static let pietra = Color(red: 0.70, green: 0.71, blue: 0.66)
    static let tegola = Color(red: 0.48, green: 0.33, blue: 0.23)
}
