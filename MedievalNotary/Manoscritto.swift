import SwiftUI

/// Un foglio scritto a mano con una parola macchiata. È un disegno del gioco, non la foto di un originale.
struct ManoscrittoView: View {
    let manoscritto: Manoscritto
    /// Dopo la trascrizione giusta la macchia sparisce.
    let letto: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ForEach(manoscritto.righe.indices, id: \.self) { i in
                let pezzi = manoscritto.righe[i].components(separatedBy: "#")
                HStack(spacing: 0) {
                    Text(pezzi[0])
                    if pezzi.count > 1 {
                        parola
                        Text(pezzi[1])
                    }
                }
                .lineLimit(1)
                .frame(maxWidth: .infinity, minHeight: 28, alignment: .leading)
                .overlay(alignment: .bottom) { Color.rubrica.opacity(0.25).frame(height: 1) } // rigatura
            }
        }
        .font(.goticoNome)
        .dynamicTypeSize(...DynamicTypeSize.large) // righe di misura fissa
        .foregroundStyle(Color.inchiostro)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color.pergamena)
        .border(Color.ocra.opacity(0.6))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Manoscritto")
        .accessibilityValue(manoscritto.righe.joined(separator: " ")
            .replacingOccurrences(of: "#", with: letto ? manoscritto.parola : String(localized: "[parola macchiata: \(manoscritto.leggibile)]")))
    }

    private var parola: some View {
        HStack(spacing: 0) {
            ForEach(Array(manoscritto.parola.enumerated()), id: \.offset) { i, lettera in
                let coperta = !letto && manoscritto.nascoste.contains(i)
                Text(String(lettera))
                    .foregroundStyle(coperta ? .clear : letto ? Color.rubrica : .inchiostro)
                    .background {
                        if coperta {
                            Cera().fill(Color(red: 0.66, green: 0.47, blue: 0.27)).frame(width: 25, height: 25).rotationEffect(.degrees(Double(i) * 50))
                        }
                    }
                    .padding(.horizontal, letto ? 0 : 1)
                    .zIndex(coperta ? 0 : 1) // le lettere leggibili restano sopra la macchia
            }
        }
    }
}
