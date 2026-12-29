import AVFoundation

/// Effetti sonori originali, generati da Strumenti/suoni.py.
@MainActor
enum Suono: String, CaseIterable {
    case campana, carta, timbro, fedele, falso, vittoria

    private static let lettori = Dictionary(uniqueKeysWithValues: allCases.compactMap { s in
        Bundle.main.url(forResource: s.rawValue, withExtension: "wav")
            .flatMap { try? AVAudioPlayer(contentsOf: $0) }
            .map { (s, $0) }
    })

    func suona(dopo attesa: TimeInterval = 0) {
        guard UserDefaults.standard.bool(forKey: Preferenza.effetti), let lettore = Self.lettori[self] else { return }
        lettore.stop()
        lettore.currentTime = 0
        lettore.play(atTime: lettore.deviceCurrentTime + attesa)
    }
}

/// La musica di sottofondo, originale anche lei: ogni mondo ha la sua, e si ripete finché il gioco è davanti.
@MainActor
enum Musica {
    private static var tema = Tema.latino
    private static var lettori: [Tema: AVAudioPlayer] = [:]

    private static var lettore: AVAudioPlayer? {
        if let l = lettori[tema] { return l }
        let l = Bundle.main.url(forResource: tema.musica, withExtension: "wav").flatMap { try? AVAudioPlayer(contentsOf: $0) }
        l?.numberOfLoops = -1
        l?.volume = 0.17 // sotto gli effetti, ma si deve sentire anche dal telefono
        lettori[tema] = l
        return l
    }

    static func cambia(_ nuovo: Tema) {
        guard nuovo != tema else { return }
        lettore?.stop()
        lettore?.currentTime = 0
        tema = nuovo
        aggiorna(attiva: true)
    }

    static func aggiorna(attiva: Bool) {
        // se chi gioca ascolta già altro, la musica tace
        if attiva, UserDefaults.standard.bool(forKey: Preferenza.musica), !AVAudioSession.sharedInstance().secondaryAudioShouldBeSilencedHint {
            lettore?.play()
        } else {
            lettore?.pause()
        }
    }
}
