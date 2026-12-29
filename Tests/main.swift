// Dalla cartella del progetto:
// swiftc MedievalNotary/{Caso,Livelli,Islam,Peste}.swift Tests/main.swift -o /tmp/medieval-notary-test && /tmp/medieval-notary-test
precondition(mondi.map(\.id) == [1, 2, 3] && Set(mondi.map(\.chiave)).count == 3 && mondi[0].chiave == "risolti")
for m in mondi { precondition(m.livelli.map(\.id) == Array(1...m.livelli.count), m.nome) }
for l in mondi.flatMap(\.livelli) {
    precondition([4, 5].contains(l.documenti.count), l.titolo)
    precondition(l.documenti.map(\.id) == ["A", "B", "C", "D", "E"].prefix(l.documenti.count).map { $0 }, l.titolo)
    var timbri = Set<Timbro>()
    for (i, d) in l.documenti.enumerated() {
        precondition(!d.fonte.isEmpty)
        // sullo sportello c'è posto per tre righe
        precondition(d.portatore.battuta.count <= 75, d.portatore.battuta)
        precondition(d.portatore.nome.count <= 17, d.portatore.nome) // e una per il nome
        let r = d.portatore.richiesta
        precondition(r.giudica(r.giusto) == .fedele)
        switch r.giusto {
        case .timbro(let giusto):
            timbri.insert(giusto)
            for t in Timbro.allCases where t != giusto {
                precondition(r.giudica(.timbro(t)) == (t == .nonProvato ? .debole : .falso))
            }
        case .passi(let passi):
            precondition(passi.count == 2)
            for p in passi {
                // il passo esiste e il suo documento è già arrivato
                let k = l.documenti.firstIndex { $0.id == p.documento }!
                precondition(k <= i && l.documenti[k].paragrafi.indices.contains(p.paragrafo), d.titolo)
                print(l.id, d.id, l.citazione(p))
            }
            precondition(r.giudica(.passi([])) == .debole)
        case .ordine(let fatti):
            precondition(Set(fatti).count == fatti.count && Risposta.mescola(fatti) != fatti)
            precondition(r.giudica(.ordine(Risposta.mescola(fatti))) == .falso)
        case .parola(let parola):
            let m = d.manoscritto!
            precondition(m.parola == parola && m.righe.filter { $0.contains("#") }.count == 1)
            precondition(m.nascoste == m.nascoste.sorted())
            // con le lettere giuste si ricompone la parola, e tutte sono tra quelle offerte
            let servono = m.nascoste.map { Array(parola)[$0] }
            precondition(r.giudica(.parola(m.componi(servono))) == .fedele)
            precondition(r.giudica(.parola(m.componi(servono.reversed()))) == .falso)
            precondition(m.lettere.count == servono.count + m.intruse.count && servono.allSatisfy(m.lettere.contains))
            // il documento stesso non regala la soluzione
            precondition(!d.paragrafi.contains { $0.contains(parola) } && !r.indizio.contains(parola))
            print(l.id, d.id, m.leggibile, String(m.lettere))
        }
    }
    // ogni timbro serve almeno una volta e c'è almeno un'altra mossa
    precondition(timbri.count == Timbro.allCases.count, l.titolo)
    precondition(l.documenti.contains { if case .timbro = $0.portatore.richiesta.giusto { false } else { true } }, l.titolo)
}
print("OK")
