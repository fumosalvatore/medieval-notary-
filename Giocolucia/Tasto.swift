import SwiftUI

/// Lo stile di ogni tasto: si abbassa sotto il dito e dà un colpetto, più forte per le mosse importanti.
struct Tasto: ButtonStyle {
    var peso = SensoryFeedback.Weight.light
    /// Falso dove il tasto spento non deve sbiadire.
    var sbiadisce = true
    @Environment(\.isEnabled) private var acceso
    @Environment(\.accessibilityReduceMotion) private var menoMovimento

    func makeBody(configuration: Configuration) -> some View {
        let premuto = configuration.isPressed
        configuration.label
            .contentShape(.rect)
            .opacity(premuto ? 0.75 : acceso || !sbiadisce ? 1 : 0.5)
            .scaleEffect(premuto && !menoMovimento ? 0.95 : 1)
            .animation(.easeOut(duration: 0.1), value: premuto)
            .sensoryFeedback(.impact(weight: peso), trigger: premuto) { $1 }
    }
}
