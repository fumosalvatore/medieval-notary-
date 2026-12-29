import Foundation

/// Italiano se il dispositivo (o l'app, in Impostazioni) è in italiano, altrimenti inglese.
/// Le schermate usano Localizable.xcstrings, i livelli Livelli.xcstrings: la chiave è sempre il testo italiano.
private func traduci(_ testo: String) -> String {
    Bundle.main.localizedString(forKey: testo, value: testo, table: "Livelli")
}

let mondi = mondiItaliani.map { $0.tradotto(traduci) }
let regole = regoleItaliane.map(traduci)
let avvertenza = traduci(avvertenzaItaliana)
let creditiGioco = creditiItaliani.map(traduci)
