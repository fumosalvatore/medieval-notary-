import SwiftUI

extension View {
    /// Copre il gioco quando lo schermo è in verticale. Sotto resta tutto com'era: girando il telefono si riprende da lì.
    func soloOrizzontale() -> some View { modifier(SoloOrizzontale()) }
}

private struct SoloOrizzontale: ViewModifier {
    @State private var verticale = false

    func body(content: Content) -> some View {
        content
            .accessibilityHidden(verticale)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onGeometryChange(for: Bool.self) { $0.size.height > $0.size.width } action: { verticale = $0 }
            .overlay { if verticale { GiraView() } }
    }
}

private struct GiraView: View {
    @Environment(\.accessibilityReduceMotion) private var menoMovimento

    var body: some View {
        VStack(spacing: 24) {
            telefono.frame(width: 130, height: 130).accessibilityHidden(true)
            Text("Gira il dispositivo").font(.goticoTitolo).foregroundStyle(Color.oro).accessibilityAddTraits(.isHeader)
            Text("Medieval Notary si gioca solo in orizzontale.").font(.testo).foregroundStyle(Color.foglio)
        }
        .multilineTextAlignment(.center)
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.notte.ignoresSafeArea())
        .contentShape(.rect) // ferma i tocchi: sotto c'è il gioco
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var telefono: some View {
        let icona = Image(systemName: "iphone").font(.system(size: 96)).foregroundStyle(Color.foglio)
        if menoMovimento {
            icona.rotationEffect(.degrees(-90))
        } else {
            icona.phaseAnimator([0.0, -90]) { $0.rotationEffect(.degrees($1)) } animation: { _ in .easeInOut(duration: 0.8).delay(0.7) }
        }
    }
}
