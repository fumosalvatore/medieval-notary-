// I livelli sono scritti in italiano; qui ogni testo passa per una funzione che lo traduce.
// Le parole macchiate e le righe dei manoscritti restano nella lingua del documento.

extension Mondo {
    func tradotto(_ t: (String) -> String) -> Mondo {
        Mondo(tema: tema, nome: t(nome), epoca: t(epoca), livelli: livelli.map { $0.tradotto(t) })
    }
}

extension Livello {
    func tradotto(_ t: (String) -> String) -> Livello {
        Livello(id: id, titolo: t(titolo), luogo: t(luogo), introduzione: t(introduzione), documenti: documenti.map { $0.tradotto(t) })
    }
}

extension Documento {
    func tradotto(_ t: (String) -> String) -> Documento {
        Documento(id: id, titolo: t(titolo), manoscritto: manoscritto, paragrafi: paragrafi.map(t), fonte: t(fonte), portatore: portatore.tradotto(t))
    }
}

extension Visitatore {
    func tradotto(_ t: (String) -> String) -> Visitatore {
        Visitatore(figura: figura, nome: t(nome), battuta: t(battuta), richiesta: richiesta.tradotta(t))
    }
}

extension Richiesta {
    func tradotta(_ t: (String) -> String) -> Richiesta {
        let risposta: Risposta = if case .ordine(let fatti) = giusto { .ordine(fatti.map(t)) } else { giusto }
        return Richiesta(affermazione: t(affermazione), giusto: risposta, indizio: t(indizio), spiegazione: t(spiegazione))
    }
}
