import SwiftUI

/// La campagna vista dall'alto, a inchiostro e acquerello: monti, abeti, grano, un'abbazia e un castello lungo la strada.
struct Carta: View {
    let tappe: [CGPoint]
    let risolti: Int

    var body: some View {
        Canvas { c, s in
            var caso = Caso(seme: 1440)
            // le figure sono disegnate per una carta di 730 × 326 punti
            let u = min(s.width / 730, s.height / 326)
            /// Porta l'origine alla base della figura, in frazioni della carta.
            func qui(_ x: CGFloat, _ y: CGFloat, _ scala: CGFloat = 1) -> GraphicsContext {
                var q = c
                q.translateBy(x: x * s.width, y: y * s.height)
                q.scaleBy(x: u * scala, y: u * scala)
                return q
            }

            prato(c, s, &caso)
            strada(c, s)

            // monti
            for (x, y, l, h) in [(0.045, 0.34, 74.0, 78.0), (0.125, 0.33, 84, 92), (0.075, 0.44, 88, 84), (0.155, 0.43, 58, 56), (0.025, 0.47, 52, 46)] {
                monte(qui(x, y), l, h, &caso)
            }
            nuvola(qui(0.05, 0.13)); nuvola(qui(0.15, 0.10, 0.8))

            // grano e casolari
            grano(qui(0.445, 0.20), 70, 36, &caso)
            grano(qui(0.565, 0.17), 60, 30, &caso)
            for x in [0.40, 0.418] { covone(qui(x, 0.30)) }
            casa(qui(0.475, 0.38))
            casa(qui(0.555, 0.36, 0.85))
            grano(qui(0.82, 0.24), 52, 34, &caso)
            grano(qui(0.97, 0.22), 54, 40, &caso)
            abbazia(qui(0.90, 0.45))

            // boschi, dal fondo al davanti
            for (zona, quanti) in [(CGRect(x: 0.20, y: 0.155, width: 0.05, height: 0.08), 6), (CGRect(x: 0.355, y: 0.155, width: 0.025, height: 0.07), 4),
                                   (CGRect(x: 0.205, y: 0.70, width: 0.20, height: 0.30), 34), (CGRect(x: 0.62, y: 0.155, width: 0.025, height: 0.04), 3)] {
                let alberi = (0..<quanti).map { _ in
                    CGPoint(x: zona.minX + caso.tra(0, 1) * zona.width, y: zona.minY + caso.tra(0, 1) * zona.height)
                }
                for p in alberi.sorted(by: { $0.y < $1.y }) { abete(qui(p.x, p.y, caso.tra(0.8, 1.15)), &caso) }
            }

            // castello sulle rocce
            for (x, y, l, h) in [(0.655, 0.90, 60.0, 62.0), (0.755, 0.88, 74, 80)] { monte(qui(x, y), l, h, &caso) }
            castello(qui(0.70, 0.965))
            monte(qui(0.775, 0.99), 46, 34, &caso)
            monte(qui(0.635, 0.99), 38, 24, &caso)

            // animali e orti
            maiale(qui(0.05, 0.955)); maiale(qui(0.125, 0.975, 0.85))
            cespuglio(qui(0.175, 0.93)); cespuglio(qui(0.585, 0.95)); cespuglio(qui(0.835, 0.72, 0.9)); cespuglio(qui(0.20, 0.56, 0.8))
            gallina(qui(0.455, 0.955)); gallina(qui(0.485, 0.975)); gallina(qui(0.515, 0.95))
            grano(qui(0.915, 0.975), 74, 24, &caso)
            covone(qui(0.845, 0.97))

            c.stroke(Path(CGRect(origin: .zero, size: s).insetBy(dx: 4, dy: 4)), with: .color(.oro), lineWidth: 3)
        }
        .accessibilityHidden(true)
    }

    // MARK: Terreno

    private func prato(_ c: GraphicsContext, _ s: CGSize, _ caso: inout Caso) {
        c.fill(Path(CGRect(origin: .zero, size: s)), with: .color(Color(red: 0.70, green: 0.75, blue: 0.49)))
        // pennellate
        for i in 0..<170 {
            let x = caso.tra(-0.1, 1) * s.width, y = caso.tra(0, 1) * s.height, l = caso.tra(30, 130)
            let tratto = Path {
                $0.move(to: CGPoint(x: x, y: y))
                $0.addQuadCurve(to: CGPoint(x: x + l, y: y + caso.tra(-10, 6)), control: CGPoint(x: x + l / 2, y: y - caso.tra(2, 14)))
            }
            let colore = i % 3 == 0 ? Color(red: 0.86, green: 0.87, blue: 0.68) : Color(red: 0.55, green: 0.64, blue: 0.36)
            c.stroke(tratto, with: .color(colore.opacity(0.22)), style: StrokeStyle(lineWidth: caso.tra(4, 15), lineCap: .round))
        }
        // dorsi delle colline e ciuffi d'erba
        for _ in 0..<16 {
            let x = caso.tra(0, 0.9) * s.width, y = caso.tra(0.1, 1) * s.height, l = caso.tra(50, 120)
            c.stroke(Path {
                $0.move(to: CGPoint(x: x, y: y))
                $0.addQuadCurve(to: CGPoint(x: x + l, y: y + 5), control: CGPoint(x: x + l * 0.45, y: y - l * 0.24))
            }, with: .color(.inchiostro.opacity(0.4)), style: StrokeStyle(lineWidth: 1, lineCap: .round))
        }
        for _ in 0..<130 {
            let x = caso.tra(0, 1) * s.width, y = caso.tra(0, 1) * s.height
            c.stroke(linea([(x - 2, y - 3), (x - 1, y), (x + 0.5, y - 4), (x + 1, y), (x + 3, y - 3)]), with: .color(.inchiostro.opacity(0.45)), lineWidth: 0.7)
        }
    }

    private func strada(_ c: GraphicsContext, _ s: CGSize) {
        let tratti = (1..<tappe.count).map { i in
            Path {
                let a = CGPoint(x: tappe[i - 1].x * s.width, y: tappe[i - 1].y * s.height), b = CGPoint(x: tappe[i].x * s.width, y: tappe[i].y * s.height)
                $0.move(to: a)
                $0.addCurve(to: b, control1: CGPoint(x: a.x + s.width * 0.10, y: a.y), control2: CGPoint(x: b.x - s.width * 0.10, y: b.y))
            }
        }
        for t in tratti { c.stroke(t, with: .color(.inchiostro), style: StrokeStyle(lineWidth: 15, lineCap: .round)) }
        for t in tratti { c.stroke(t, with: .color(Color(red: 0.85, green: 0.69, blue: 0.46)), style: StrokeStyle(lineWidth: 12, lineCap: .round)) }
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
