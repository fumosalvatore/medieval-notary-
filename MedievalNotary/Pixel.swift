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
    static func ritratto(_ figura: Figura) -> Pixel {
        let pelle: [Character: Color] = [
            "s": Color(red: 0.78, green: 0.56, blue: 0.40), "o": Color(red: 0.60, green: 0.39, blue: 0.27),
            "e": .notte, "m": Color(red: 0.45, green: 0.20, blue: 0.16), "w": .foglio,
        ]
        let (righe, abito): ([String], [Character: Color]) = switch figura {
        case .chierico: (chierico, ["h": Color(red: 0.30, green: 0.20, blue: 0.13), "c": Color(red: 0.20, green: 0.18, blue: 0.20)])
        case .monaco: (monaco, ["h": Color(red: 0.38, green: 0.27, blue: 0.17), "c": Color(red: 0.31, green: 0.21, blue: 0.13), "a": Color(red: 0.70, green: 0.67, blue: 0.60)])
        case .studiosa: (studiosa, ["h": Color(red: 0.42, green: 0.17, blue: 0.10), "c": .oltremare, "g": .oro])
        case .umanista: (umanista, ["h": .rubrica, "k": Color(red: 0.40, green: 0.06, blue: 0.05), "c": Color(red: 0.45, green: 0.10, blue: 0.10)])
        case .studioso: (studioso, ["h": Color(red: 0.45, green: 0.43, blue: 0.40), "c": .verderame, "g": .notte])
        case .soldato: (soldato, ["h": Color(red: 0.55, green: 0.56, blue: 0.58), "k": Color(red: 0.36, green: 0.37, blue: 0.40), "c": .rubrica, "g": .oro])
        case .dama: (dama, ["h": .foglio, "k": Color(red: 0.80, green: 0.74, blue: 0.62), "c": .verderame, "g": .oro])
        case .mercante: (mercante, ["h": Color(red: 0.16, green: 0.30, blue: 0.42), "k": Color(red: 0.10, green: 0.20, blue: 0.30), "a": Color(red: 0.32, green: 0.20, blue: 0.12), "c": .ocra])
        }
        return Pixel(righe: righe, colori: pelle.merging(abito) { $1 })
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

    static let passante = Pixel(righe: [
        "..x..", ".xxx.", ".xxx.", "..x..", ".xxx.", "xxxxx", "xxxxx", ".xxx.", ".xxx.", ".x.x.", ".x.x.",
    ], colori: ["x": .notte])

    static func timbro(_ t: Timbro) -> Pixel {
        Pixel(righe: [
            "...xxxx...", "..xxxxxx..", "..xxxxxx..", "...xxxx...", "....xx....", "....xx....", "..xxxxxx..", ".xxxxxxxx.", "cccccccccc", "cccccccccc",
        ], colori: ["x": Color(red: 0.45, green: 0.28, blue: 0.15), "c": t.colore])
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
    private static let soldato = [
        "......hhhh......",
        "....hhhhhhhh....",
        "...hhhhhhhhhh...",
        "...hhhhhhhhhh...",
        "..kkkkkkkkkkkk..",
        "..kssssoossssk..",
        "..ksewsooswesk..",
        "..kssssoossssk..",
        "..kksssoossskk..",
        "..kksssssssskk..",
        "..kkssmmmmsskk..",
        "..kkksssssskkk..",
        "..kkkkkkkkkkkk..",
        "..hkkkkkkkkkkh..",
        ".hhccccggcccchh.",
        "hhhcccggggccchhh",
        "hhhccccggcccchhh",
    ]
    private static let chierico = [
        ".....hhhhhh.....",
        "....hssssssh....",
        "...hssssssssh...",
        "...hhhhhhhhhh...",
        "...hssssssssh...",
        "...hsoossoosh...",
        "...ssewsswess...",
        "...ssssoossss...",
        "....sssoosss....",
        "....ssssssss....",
        "....ssmmmmss....",
        ".....soooos.....",
        "......ssss......",
        "...ccccwwcccc...",
        "..cccccwwccccc..",
        ".cccccccccccccc.",
        ".cccccccccccccc.",
    ]
    private static let dama = [
        ".....hhhhhh.....",
        "...hhhhhhhhhh...",
        "..hhhhhhhhhhhh..",
        "..hhgggggggghh..",
        "..hksssssssskh..",
        "..hkoossssookh..",
        "..hkewsssswekh..",
        "..hksssoossskh..",
        "..hksssoossskh..",
        "..hksssssssskh..",
        "..hkksmmmmskkh..",
        "..hhkksssskkhh..",
        "..hhhkkkkkkhhh..",
        "..hhhhkkkkhhhh..",
        "..hhccccccchhh..",
        ".ccccccggcccccc.",
        ".cccccggggccccc.",
    ]
    private static let mercante = [
        "...hhhhhhhhhh...",
        "..hhhhhhhhhhhh..",
        ".hhhhhhhhhhhhhh.",
        ".kkkkkkkkkkkkkk.",
        "...assssssssa...",
        "...aoossssooa...",
        "...sewsssswes...",
        "...ssssoossss...",
        "...assaooassa...",
        "...aaaaaaaaaa...",
        "...aaaammaaaa...",
        "....aaaaaaaa....",
        ".....aaaaaa.....",
        "...ccchaahccc...",
        "..cccchhhhcccc..",
        ".ccccchhhhccccc.",
        ".ccccchhhhccccc.",
    ]
    private static let monaco = [
        "......hhhh......",
        "....hhhhhhhh....",
        "...hhhhhhhhhh...",
        "..hhhoooooohhh..",
        "..hhsssssssshh..",
        "..hhsaassaashh..",
        "..hhsewssweshh..",
        "..hhsssoossshh..",
        "..hhssaooasshh..",
        "..hhaaaaaaaahh..",
        "..hhaaammaaahh..",
        "..hhaaaaaaaahh..",
        "..hhhaaaaaahhh..",
        ".cchhhaaaahhhcc.",
        ".ccchhhaahhhccc.",
        "cccccchhhhcccccc",
        "cccccccccccccccc",
    ]
    private static let studiosa = [
        ".....hhhhhh.....",
        "...hhhhhhhhhh...",
        "..hhhhhhhhhhhh..",
        "..hhhsssshhhhh..",
        "..hhsssssssshh..",
        "..hhsoossooshh..",
        "..hhgggssggghh..",
        "..hhgewggweghh..",
        "..hhgggooggghh..",
        "..hhsssssssshh..",
        "..hhsssmmssshh..",
        "..hhhssssssshh..",
        "..hhh.ssss.hhh..",
        "...ccwwsswwcc...",
        "..ccccwwwwcccc..",
        ".cccccewweccccc.",
        ".ccccccwwcccccc.",
    ]
    private static let umanista = [
        "....hhhhhhhh....",
        "..hhhhhhhhhhhh..",
        ".hhhhhhhhhhhhhh.",
        ".hkkkkkkkkkkkkh.",
        ".hhssssssssss...",
        ".hhsoossoosss...",
        ".hhsewsswesss...",
        ".hhssssoossss...",
        ".hh.sssoosss....",
        ".hh.ssssssss....",
        ".hh.sssmmmss....",
        ".hhh.soooos.....",
        ".hhh..ssss......",
        "..hhccwwwwccc...",
        "..hhcccwwccccc..",
        ".chhcccccccccc..",
        ".cccccccccccccc.",
    ]
    private static let studioso = [
        "................",
        ".....hhhhhh.....",
        "....hhhhhhhh....",
        "...hhsssssshh...",
        "...hssssssssh...",
        "...hsoossoosh...",
        "...ggggssgggg...",
        "...sgewggwegs...",
        "...sgggoogggs...",
        "....ssshhsss....",
        "....sshhhhss....",
        "....sssmmsss....",
        ".....ssssss.....",
        "...cccwwwwccc...",
        "..cccccewccccc..",
        ".ccccccewcccccc.",
        ".ccccccecccccccc",
    ]
}

/// La via davanti allo studio, con chi aspetta ancora il suo turno.
struct Via: View {
    let inFila: Int

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Canvas { c, s in
                let u = s.height / 20
                func blocco(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ colore: Color) {
                    c.fill(Path(CGRect(x: x * u, y: y * u, width: w * u, height: h * u)), with: .color(colore))
                }
                let cielo = Color(red: 0.42, green: 0.40, blue: 0.38), pietra = Color(red: 0.30, green: 0.28, blue: 0.26)
                let selciato = Color(red: 0.36, green: 0.33, blue: 0.30)
                let larga = s.width / u
                blocco(0, 0, larga, 20, cielo)
                // case, torri merlate e archi, ripetuti lungo la via
                for i in 0...Int(larga / 34) {
                    let x = CGFloat(i) * 34
                    blocco(x, 6, 14, 10, pietra)
                    for f in 0..<3 { blocco(x + 2 + CGFloat(f) * 4, 9, 2, 3, .notte) }
                    blocco(x + 16, 2, 7, 14, pietra)
                    for m in 0..<3 { blocco(x + 16 + CGFloat(m) * 2.8, 0.8, 1.4, 1.4, pietra) }
                    blocco(x + 18.5, 5, 2, 3, .notte)
                    blocco(x + 24, 9, 9, 7, pietra)
                    blocco(x + 26, 11, 5, 5, .notte)
                    blocco(x + 27, 10, 3, 1, .notte)
                }
                blocco(0, 16, larga, 4, selciato)
                for i in 0...Int(larga / 5) { blocco(CGFloat(i) * 5 + CGFloat(i % 2) * 2, i % 2 == 0 ? 17 : 18.6, 2, 0.5, pietra) }
            }
            HStack(spacing: 4) {
                ForEach(0..<inFila, id: \.self) { _ in Pixel.passante.frame(width: 18, height: 38) }
            }
            .padding(.leading, 60)
            .padding(.bottom, 3)
        }
        .clipped()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(inFila == 0 ? "La fila è vuota" : "In fila: \(inFila)")
    }
}
