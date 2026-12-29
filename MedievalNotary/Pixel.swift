import SwiftUI

/// Disegno a pixel: una lettera per colore, il punto è trasparente.
struct Pixel: View {
    let righe: [String]
    let colori: [Character: Color]

    var body: some View {
        Canvas { c, s in
            let lato = min(s.width / CGFloat(righe[0].count), s.height / CGFloat(righe.count))
            let x0 = (s.width - lato * CGFloat(righe[0].count)) / 2
            let y0 = s.height - lato * CGFloat(righe.count)
            for (y, riga) in righe.enumerated() {
                for (x, k) in riga.enumerated() {
                    guard let colore = colori[k] else { continue }
                    // mezzo punto in più per non lasciare fessure tra i pixel
                    c.fill(Path(CGRect(x: x0 + CGFloat(x) * lato, y: y0 + CGFloat(y) * lato, width: lato + 0.5, height: lato + 0.5)), with: .color(colore))
                }
            }
        }
        .accessibilityHidden(true)
    }
}

extension Pixel {
    /// I ritratti generati scrivono i colori come 0xRRGGBB.
    init(righe: [String], tinte: [Character: Int]) {
        self.init(righe: righe, colori: tinte.mapValues { v in
            Color(red: Double(v >> 16 & 255) / 255, green: Double(v >> 8 & 255) / 255, blue: Double(v & 255) / 255)
        })
    }

    static let libro = Pixel(righe: [
        ".xxxxxxxxxx.", "xxxxxxxxxxxx", "xxggggggggxx", "xxgxxxxxxgxx", "xxgxxggxxgxx", "xxgxggggxgxx",
        "xxgxxggxxgxx", "xxgxxxxxxgxx", "xxggggggggxx", "xxxxxxxxxxxx", "xwwwwwwwwwww", ".xxxxxxxxxxx",
    ], colori: ["x": .oltremare, "g": .oro, "w": .pergamena])

    /// Il sigillo finale: intero con il segno del notaio, oppure spezzato. Le righe vengono da Strumenti/sigilli.py.
    static func sigillo(rotto: Bool) -> Pixel {
        let lacci: [Character: Color] = ["p": Color(red: 0.76, green: 0.63, blue: 0.42), "n": Color(red: 0.58, green: 0.45, blue: 0.27)]
        let cera: [Character: Color] = rotto
            ? ["c": .rubrica, "d": Color(red: 0.36, green: 0.05, blue: 0.05), "l": Color(red: 0.78, green: 0.27, blue: 0.20)]
            : ["c": .verderame, "d": Color(red: 0.06, green: 0.20, blue: 0.13), "l": Color(red: 0.36, green: 0.58, blue: 0.40)]
        return Pixel(righe: rotto ? spezzato : intero, colori: lacci.merging(cera) { $1 })
    }

    /// Il segno accanto al verdetto: croce, punto di domanda o cancellatura.
    static func segno(_ g: Giudizio) -> Pixel {
        let righe = switch g {
        case .fedele: ["...xxx...", "...xxx...", "....x....", "xx..x..xx", "xxxxxxxxx", "xx..x..xx", "....x....", "...xxx...", "...xxx..."]
        case .debole: ["..xxxxx..", ".xx...xx.", ".xx...xx.", ".....xx..", "....xx...", "....xx...", ".........", "....xx...", "....xx..."]
        case .falso: ["xx.....x.", "xxx...xxx", ".xxx.xxx.", "..xxxxx..", "...xxx...", "..xxxxx..", ".xxx.xxx.", "xxx...xxx", ".x.....xx"]
        }
        return Pixel(righe: righe, colori: ["x": g.colore])
    }

    /// Una sagoma in fila: con il turbante o con il becco, secondo il mondo.
    static func passante(_ tema: Tema) -> Pixel {
        switch tema {
        case .latino: Pixel(righe: [
            "...xxxx...", "..xxxxxx..", "..xxxxxxx.", "..xxxxx...", "..xxxxxx..", "..xxxxx...", "...xxx....", "..xxxxx...", ".xxxxxxx..", "xxxxxxxx..",
            "xxxxxxxxx.", "xx.xxxx.xx", "xx.xxxx.xx", "xx.xxxx...", ".xxxxxxx..", ".xxxxxxx..", ".xxxxxxx..", "..xxxxx...", "..xx.xx...", "..xx.xx...", "..xx.xxx..",
        ], colori: ["x": .notte])
        case .islam: Pixel(righe: [
            "...xxxx...", ".xxxxxxxx.", "xxxxxxxxx.", ".xxxxxxxx.", "..xxxxx...", "..xxxxxx..", "..xxxxx...", "...xxxx...", "..xxxxx...", ".xxxxxxx..",
            "xxxxxxxxx.", "xxxxxxxxx.", "xxxxxxx.xx", ".xxxxxx.xx", ".xxxxxx...", ".xxxxxxx..", ".xxxxxxx..", "xxxxxxxx..", "xxxxxxxxx.", "xxxxxxxxx.", "..xx.xxx..",
        ], colori: ["x": .notte])
        case .peste: Pixel(righe: [
            "...xxxx...", "...xxxx...", "...xxxx...", "xxxxxxxxx.", "..xxxxx...", "..xx.xxx..", "..xxxxxxx.", "..xxxx.xxx", "..xxx...xx", "..xxxx...x",
            ".xxxxxx...", ".xxxxxxx..", "xxxxxxxx..", "xxxxxxxx..", "xxxxxxxx..", "xxxxxxxxx.", "xxxxxxxxx.", "xxxxxxxxx.", "xxxxxxxxx.", "..xx.xx...", "..xx.xxx..",
        ], colori: ["x": Color(red: 0.62, green: 0.56, blue: 0.52)])
        }
    }

    private static let intero = [
        "..............................",
        "..............................",
        "........llllllllllccc.........",
        ".......llcccccccccccccc.......",
        "......llcccddddddddccccc......",
        ".....llccddlclclclcddcccc.....",
        ".....lccddlccccccclcddcccc....",
        "....llcdclcccccccccccldccd....",
        "...llcddlcccccllccccccddcdd...",
        "...lccdlcccccllllccccccdccd...",
        "..llcdlcccccccllddcccclcdcd...",
        "..llcdcccclccclldcclcccldcdd..",
        "..lccdlccllllllllllllcccdcdd..",
        "..lccdccccldddlldddlddcldcdd..",
        "..lccdlccccdcclldcccdcccdcdd..",
        "..lccdcccccccclldccccccldcdd..",
        "..llcdlccccccllllcccccccdcdd..",
        "...ccdclccccllddllcccccldcd...",
        "...cccdccccllllllllcccldccd...",
        "....ccddccllllllllllclddcdd...",
        ".....ccdlccdddddddddlcdccd....",
        ".....cccddclccccccclddccdd....",
        "......cccddclclclclddccdd.....",
        ".......ccccddddddddccdd.......",
        "........ddcccccccccddd........",
        ".......npdddcccccdddppp.......",
        ".......npppddddddd.nppp.......",
        ".......nppp........nppp.......",
        ".......nppp........nppp.......",
        ".......nppp........nppp.......",
        "......nppp..........nppp......",
        "......nppp..........nppp......",
        "......nppp..........nppp......",
        "......n..p..........n..p......",
    ]
    private static let spezzato = [
        "..................................",
        "..................................",
        "........lllllllld.................",
        ".......llccccccd..........cc......",
        "......llcccdddd.....dcc....c......",
        ".....llccddlcd.....dccc...........",
        ".....lccddlcd.....ddddc......c....",
        "....llcdclcccd...dlclcd...........",
        "...llcddlcccccd.dcccclc...........",
        "...lccdlccccclld.dccccccldccd.....",
        "..llcdlccccccclld.dccccccddcdd....",
        "..llcdcccclcccld...dccccccdccd....",
        "..lccdlccllllld.....dcccclcdcd....",
        "..lccdcccclddd.....dcclcccldcdd...",
        "..lccdlccccdd.....dlllllcccdcdd...",
        "..lccdcccccccd...dldddlddcldcdd...",
        "..llcdlccccccld.dlldcccdcccdcdd...",
        "...ccdclcccclldd.dldccccccldcdd...",
        "...cccdccccllllld.dlcccccccdcdd...",
        "....ccddccllllld...dlcccccldcd....",
        ".....ccdlccdddd.....dlcccldccd....",
        ".....cccddclcd.....dlllclddcdd....",
        "......cccddcd.....dddddlcdccd.....",
        ".......ccccddd...dcccclddccdd.....",
        "........ddccccd.dlclclddccdd......",
        ".......npdddcccd.dddddccdd........",
        ".......npppdddddd.dcccddd.........",
        ".......nppp........ddddppp........",
        ".......nppp.........d.nppp........",
        ".......nppp...........nppp........",
        "......nppp............nppp........",
        "......nppp............nppp........",
        "......nppp.............nppp.......",
        "......n..p.............nppp.......",
    ]
}

/// La via davanti allo studio, con chi aspetta ancora il suo turno. Ogni mondo ha le sue case.
struct Via: View {
    let inFila: Int
    @Environment(\.tema) private var tema

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Canvas { c, s in
                let u = s.height / 20
                let larga = s.width / u
                func blocco(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ colore: Color) {
                    c.fill(Path(CGRect(x: x * u, y: y * u, width: w * u, height: h * u)), with: .color(colore))
                }
                func tinta(_ r: Double, _ g: Double, _ b: Double) -> Color { Color(red: r, green: g, blue: b) }
                let (cielo, pietra, selciato) = switch tema {
                case .latino: (tinta(0.42, 0.40, 0.38), tinta(0.30, 0.28, 0.26), tinta(0.36, 0.33, 0.30))
                case .islam: (tinta(0.83, 0.60, 0.38), tinta(0.58, 0.38, 0.24), tinta(0.66, 0.48, 0.30))
                case .peste: (tinta(0.25, 0.12, 0.13), tinta(0.13, 0.11, 0.13), tinta(0.19, 0.16, 0.17))
                }
                blocco(0, 0, larga, 20, cielo)
                if tema == .peste { // la luna rossa
                    blocco(larga * 0.62, 1.5, 5, 7, tinta(0.62, 0.16, 0.12))
                    blocco(larga * 0.62 - 1, 2.5, 7, 5, tinta(0.62, 0.16, 0.12))
                }
                // case e torri, ripetute lungo la via
                for i in 0...Int(larga / 34) {
                    let x = CGFloat(i) * 34
                    switch tema {
                    case .latino:
                        blocco(x, 6, 14, 10, pietra)
                        for f in 0..<3 { blocco(x + 2 + CGFloat(f) * 4, 9, 2, 3, .notte) }
                        blocco(x + 16, 2, 7, 14, pietra)
                        for m in 0..<3 { blocco(x + 16 + CGFloat(m) * 2.8, 0.8, 1.4, 1.4, pietra) }
                        blocco(x + 18.5, 5, 2, 3, .notte)
                        blocco(x + 24, 9, 9, 7, pietra)
                        blocco(x + 26, 11, 5, 5, .notte)
                        blocco(x + 27, 10, 3, 1, .notte)
                    case .islam:
                        // una cupola, un minareto, una casa con la terrazza e una palma
                        for (rientro, y) in [(0.0, 7.0), (0.6, 6), (1.6, 5), (3, 4), (4.4, 3)] { blocco(x + 1 + rientro, y, 10 - rientro * 2, 1, tinta(0.16, 0.44, 0.44)) }
                        blocco(x + 5.7, 1.2, 0.7, 2, .oro)
                        blocco(x, 8, 12, 8, pietra)
                        blocco(x + 4, 11, 4, 5, .notte)
                        blocco(x + 5, 10, 2, 1, .notte)
                        blocco(x + 14, 3, 3, 13, pietra)
                        blocco(x + 13.4, 5.5, 4.2, 1, .oro)
                        blocco(x + 14.7, 1.4, 1.6, 1.8, tinta(0.16, 0.44, 0.44))
                        blocco(x + 19, 9, 8, 7, pietra)
                        for f in 0..<2 { blocco(x + 20.5 + CGFloat(f) * 3, 11, 1.8, 2.4, .notte) }
                        blocco(x + 30, 8, 1, 8, tinta(0.34, 0.21, 0.13))
                        for (dx, dy, w) in [(-3.0, 7.0, 7.0), (-2, 6, 5), (-3.6, 8, 1.4), (3.2, 8, 1.4)] { blocco(x + dx + 30, dy, w, 1, tinta(0.22, 0.38, 0.20)) }
                    case .peste:
                        // case sbarrate con la croce rossa sulla porta, un campanile storto, un comignolo che fuma
                        for r in 0..<5 { blocco(x + CGFloat(r) * 1.4, 7 - CGFloat(r), 14 - CGFloat(r) * 2.8, 1, pietra) }
                        blocco(x, 8, 14, 8, pietra)
                        blocco(x + 5, 10.5, 4, 5.5, tinta(0.24, 0.18, 0.16))
                        blocco(x + 6.6, 11.2, 0.8, 3.6, tinta(0.72, 0.12, 0.10))
                        blocco(x + 5.7, 12.2, 2.6, 0.8, tinta(0.72, 0.12, 0.10))
                        blocco(x + 1.4, 10, 2, 2, tinta(0.78, 0.55, 0.20))
                        blocco(x + 17, 4, 5, 12, pietra)
                        blocco(x + 18, 2.5, 3, 1.5, pietra)
                        blocco(x + 19.2, 0.6, 0.6, 2, pietra)
                        blocco(x + 18.6, 1.1, 1.8, 0.6, pietra)
                        blocco(x + 18.6, 6, 1.8, 2.4, .notte)
                        blocco(x + 24, 9, 9, 7, pietra)
                        blocco(x + 29, 6.5, 1.8, 2.5, pietra)
                        for f in 0..<3 { blocco(x + 29.4 + CGFloat(f) * 0.9, 4.6 - CGFloat(f) * 1.6, 1.6, 1.4, tinta(0.40, 0.30, 0.30).opacity(0.7 - Double(f) * 0.2)) }
                        blocco(x + 26, 11, 1.8, 2, .notte)
                    }
                }
                blocco(0, 16, larga, 4, selciato)
                for i in 0...Int(larga / 5) { blocco(CGFloat(i) * 5 + CGFloat(i % 2) * 2, i % 2 == 0 ? 17 : 18.6, 2, 0.5, pietra) }
            }
            HStack(spacing: 4) {
                ForEach(0..<inFila, id: \.self) { _ in Pixel.passante(tema).frame(width: 18, height: 38) }
            }
            .padding(.leading, 60)
            .padding(.bottom, 3)
        }
        .clipped()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(inFila == 0 ? "La fila è vuota" : "In fila: \(inFila)")
    }
}
