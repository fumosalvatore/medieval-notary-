import SwiftUI

/// Le scelte di chi gioca, conservate in UserDefaults.
enum Preferenza {
    static let font = "fontAccessibile", musica = "musica", effetti = "effetti"

    static func registra() {
        UserDefaults.standard.register(defaults: [font: false, musica: true, effetti: true])
    }
}

struct ImpostazioniView: View {
    let indietro: () -> Void
    @AppStorage(Preferenza.font) private var fontAccessibile = false
    @AppStorage(Preferenza.musica) private var musica = true
    @AppStorage(Preferenza.effetti) private var effetti = true

    var body: some View {
        VStack(spacing: 0) {
            Testata(titolo: String(localized: "Impostazioni"), indietro: indietro)
                .id(fontAccessibile) // ridisegna il titolo con il nuovo carattere
            ScrollView {
                VStack(spacing: 12) {
                    voce("Font accessibile", "Caratteri semplici e più grandi al posto del gotico.", $fontAccessibile)
                    Divider().overlay(Color.oro)
                    voce("Musica", "Un brano diverso per ogni mondo.", $musica)
                    Divider().overlay(Color.oro)
                    voce("Effetti sonori", "Timbri, campana, successo ed errore.", $effetti)
                }
                .foregroundStyle(Color.inchiostro)
                .padding(20)
                .frame(maxWidth: 560)
                .background(Color.foglio)
                .border(Color.oro, width: 2)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
            }
        }
        .background(Color.legno.ignoresSafeArea())
        .onChange(of: musica) { Musica.aggiorna(attiva: true) }
    }

    private func voce(_ titolo: LocalizedStringKey, _ nota: LocalizedStringKey, _ valore: Binding<Bool>) -> some View {
        Toggle(isOn: valore) {
            VStack(alignment: .leading, spacing: 2) {
                Text(titolo).font(.evidenza)
                Text(nota).font(.nota)
            }
        }
        .tint(.verderame)
        .frame(minHeight: 44)
        .sensoryFeedback(.selection, trigger: valore.wrappedValue)
    }
}
