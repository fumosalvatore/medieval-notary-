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

/// La musica di sottofondo, originale anche lei: si ripete finché il gioco è davanti.
@MainActor
enum Musica {
    private static let lettore: AVAudioPlayer? = {
        let l = Bundle.main.url(forResource: "musica", withExtension: "wav").flatMap { try? AVAudioPlayer(contentsOf: $0) }
        l?.numberOfLoops = -1
        l?.volume = 0.17 // sotto gli effetti, ma si deve sentire anche dal telefono
        return l
    }()

    static func aggiorna(attiva: Bool) {
        // se chi gioca ascolta già altro, il liuto tace
        if attiva, UserDefaults.standard.bool(forKey: Preferenza.musica), !AVAudioSession.sharedInstance().secondaryAudioShouldBeSilencedHint {
            lettore?.play()
        } else {
            lettore?.pause()
        }
    }
}
