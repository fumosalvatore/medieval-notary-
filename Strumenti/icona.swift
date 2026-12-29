// Disegna i livelli dell'icona Liquid Glass. Dalla cartella del progetto:
// swift Strumenti/icona.swift
import AppKit

let lato = 1024.0
let cartella = "MedievalNotary/AppIcon.icon/Assets/"
let oro = "#D6A83C", foglio = "#F9F0D6", rubrica = "#9E1C16"

func svg(_ p: CGPath) -> String {
    var d = ""
    func n(_ q: CGPoint) -> String { String(format: "%.2f %.2f", q.x, q.y) }
    p.applyWithBlock { e in
        let q = e.pointee.points
        switch e.pointee.type {
        case .moveToPoint: d += "M\(n(q[0]))"
        case .addLineToPoint: d += "L\(n(q[0]))"
        case .addQuadCurveToPoint: d += "Q\(n(q[0])) \(n(q[1]))"
        case .addCurveToPoint: d += "C\(n(q[0])) \(n(q[1])) \(n(q[2]))"
        case .closeSubpath: d += "Z"
        @unknown default: break
        }
    }
    return d
}

func salva(_ nome: String, _ forme: [(CGPath, String)]) throws {
    let corpo = forme.map { "<path fill=\"\($1)\" d=\"\(svg($0))\"/>" }.joined(separator: "\n")
    try "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"1024\" height=\"1024\" viewBox=\"0 0 1024 1024\">\n\(corpo)\n</svg>\n"
        .write(toFile: cartella + nome + ".svg", atomically: true, encoding: .utf8)
}

// racemi e perle, uguali nei quattro angoli
let racemi = CGMutablePath(), perle = CGMutablePath()
for (sx, sy) in [(1.0, 1.0), (-1, 1), (1, -1), (-1, -1)] {
    let angolo = CGAffineTransform(translationX: lato / 2, y: lato / 2).scaledBy(x: sx * lato * 0.95, y: sy * lato * 0.95).translatedBy(x: -0.5, y: -0.5)
    for specchiato in [false, true] {
        let spirale = CGMutablePath()
        for i in 0...90 {
            let t = Double(i) / 90, r = 0.13 * (1 - t * 0.85), a = .pi + t * 3.5 * .pi
            let x = 0.30 + r * cos(a), y = 0.115 + r * sin(a) * 0.6
            let p = specchiato ? CGPoint(x: y, y: x) : CGPoint(x: x, y: y)
            if i == 0 { spirale.move(to: p) } else { spirale.addLine(to: p) }
        }
        racemi.addPath(spirale.copy(strokingWithWidth: 0.02, lineCap: .round, lineJoin: .round, miterLimit: 1), transform: angolo)
    }
    for (x, y) in [(0.445, 0.105), (0.105, 0.445)] {
        perle.addEllipse(in: CGRect(x: x - 0.026, y: y - 0.026, width: 0.052, height: 0.052), transform: angolo)
    }
}
try salva("racemi", [(racemi, oro), (perle, foglio)])

func riquadro(_ margine: Double, _ raggio: Double) -> CGPath {
    CGPath(roundedRect: CGRect(x: margine, y: margine, width: lato - 2 * margine, height: lato - 2 * margine), cornerWidth: raggio, cornerHeight: raggio, transform: nil)
}
try salva("cornice", [(riquadro(196, 104), oro)])
try salva("riquadro", [(riquadro(222, 80), rubrica)])

// la lettera, nello stesso carattere con grazie dei capilettera del gioco
let base = NSFont.systemFont(ofSize: 550, weight: .black)
let carattere = NSFont(descriptor: base.fontDescriptor.withDesign(.serif)!, size: 550)! as CTFont
var codice = Array("M".utf16), glifo: [CGGlyph] = [0]
CTFontGetGlyphsForCharacters(carattere, &codice, &glifo, 1)
let emme = CTFontCreatePathForGlyph(carattere, glifo[0], nil)!
let r = emme.boundingBoxOfPath
var centra = CGAffineTransform(a: 1, b: 0, c: 0, d: -1, tx: lato / 2 - r.midX, ty: lato / 2 + r.midY)
try salva("lettera", [(emme.copy(using: &centra)!, foglio)])
