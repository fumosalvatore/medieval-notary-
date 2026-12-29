"""Genera la musica e gli effetti sonori del gioco: python3 Strumenti/suoni.py"""
import math, pathlib, random, struct, wave

HZ = 22050
random.seed(1440)


def onda(hz, t):
    return math.sin(2 * math.pi * hz * t)


def fruscio(n, morbido):
    """Rumore filtrato: più alto è `morbido`, più il suono è cupo."""
    y = 0
    for _ in range(n):
        y += (random.uniform(-1, 1) - y) / morbido
        yield y


def salva(nome, durata, f, morbido=2):
    n = int(HZ * durata)
    x = [f(i / HZ, r) for i, r in enumerate(fruscio(n, morbido))]
    # sfuma la fine, per non chiudere con uno scatto
    x = [v * min(1, (n - i) / 400) for i, v in enumerate(x)]
    scrivi(nome, x)


def scrivi(nome, x):
    picco = max(map(abs, x))
    with wave.open(str(pathlib.Path(__file__).parent.parent / "MedievalNotary/Suoni" / f"{nome}.wav"), "wb") as w:
        w.setparams((1, 2, HZ, 0, "NONE", ""))
        w.writeframes(b"".join(struct.pack("<h", int(v / picco * 0.7 * 32767)) for v in x))


salva("timbro", 0.3, lambda t, r: 1.2 * onda(95 - 90 * t, t) * math.exp(-18 * t) + 2 * r * math.exp(-60 * t), 3)
salva("carta", 0.3, lambda t, r: r * math.sin(math.pi * t / 0.3) * (0.6 + 0.4 * onda(23, t)), 1.5)
salva("campana", 1.4, lambda t, r: sum(a * onda(660 * k, t) * math.exp(-d * t) for k, a, d in [(0.5, 0.5, 2), (1, 1, 3), (1.19, 0.5, 4), (2, 0.4, 5), (2.74, 0.25, 7)]))
salva("fedele", 1.1, lambda t, r: sum(onda(hz, t - q) * math.exp(-5 * (t - q)) for hz, q in [(392, 0), (494, 0.13), (587, 0.26)] if t >= q))
# tre note che scendono, l'ultima stonata: si sente anche dagli altoparlanti piccoli
salva("falso", 1.1, lambda t, r: sum(onda(hz * k, t - q) / k * math.exp(-d * (t - q)) for hz, q, d in [(311, 0, 9), (277, 0.17, 9), (208, 0.34, 4), (220, 0.34, 4)] for k in (1, 2, 3) if t >= q))
# la missione compiuta: un arpeggio che sale e si ferma sull'accordo
salva("vittoria", 2.4, lambda t, r: sum(onda(hz * k, t - q) / k ** 1.5 * math.exp(-d * (t - q)) for hz, q, d in [(392, 0, 6), (494, 0.14, 6), (587, 0.28, 6), (784, 0.42, 2.2), (587, 0.6, 2.2), (494, 0.6, 2.2), (988, 0.6, 2.2)] for k in (1, 2, 3) if t >= q))


# Musiche di sottofondo, tutte originali. Le note sono (altezza MIDI, durata); None è una pausa.
def onde(hz, t, armoniche, pendenza, spegni):
    return sum(onda(hz * k, t) / k ** pendenza * math.exp(-(spegni + 1.2 * k) * t) for k in armoniche)


class Brano:
    """Un brano che si ripete senza stacchi: le code delle note finiscono all'inizio."""

    def __init__(self, passo, passi):
        self.passo, self.n = passo, int(HZ * passo * passi)
        self.durata = self.n / HZ
        self.x = [0.0] * self.n
        self.pronte = {}

    def suona(self, chiave, quando, forza, lunga, f):
        """`f` disegna il suono; con la stessa chiave si riusa quello già fatto."""
        if chiave not in self.pronte:
            m = int(HZ * lunga)
            self.pronte[chiave] = [f(i / HZ) * min(1, i / 60, (m - i) / 800) for i in range(m)]
        i0 = int(quando * self.passo * HZ)
        for i, v in enumerate(self.pronte[chiave]):
            self.x[(i0 + i) % self.n] += forza * v

    def corda(self, midi, quando, forza, lunga=1.8, armoniche=range(1, 6), pendenza=1.2, spegni=1.5):
        if midi is not None:
            hz = 440 * 2 ** ((midi - 69) / 12)
            self.suona((midi, lunga, tuple(armoniche)), quando, forza, lunga, lambda t: onde(hz, t, armoniche, pendenza, spegni))

    def bordone(self, hz, forza, giri=4, battito=0.25):
        """Compie un numero intero di giri, per ricominciare dallo stesso punto."""
        hz = round(hz * self.durata) / self.durata
        for i in range(self.n):
            t = i / HZ
            self.x[i] += forza * onda(hz, t) * (1 - battito + battito * onda(giri / self.durata, t))

    def melodia(self, note, forza, **come):
        quando = 0
        for midi, d in note:
            self.corda(midi, quando, forza, **come)
            quando += d
        return quando


def musica():
    """L'Occidente latino: liuto in modo dorico."""
    melodia = [
        (62, 2), (65, 1), (69, 3), (67, 2), (65, 1), (64, 3), (65, 2), (64, 1), (62, 2), (60, 1), (62, 6),
        (62, 2), (65, 1), (69, 2), (71, 1), (72, 2), (71, 1), (69, 3), (67, 1), (65, 1), (64, 1), (65, 2), (64, 1), (62, 6),
        (69, 2), (69, 1), (72, 3), (71, 2), (69, 1), (67, 3), (69, 2), (67, 1), (65, 2), (64, 1), (65, 3), (64, 3),
        (62, 2), (65, 1), (69, 3), (67, 2), (65, 1), (64, 2), (62, 1), (60, 2), (62, 1), (64, 2), (60, 1), (62, 6),
    ]
    re, do, fa, sol, la = (50, 57, 62), (48, 55, 60), (53, 57, 60), (55, 59, 62), (45, 52, 57)
    accordi = [re, do, re, re, re, fa, do, re, fa, sol, fa, la, re, do, la, re]
    b = Brano(0.36, 6 * len(accordi))
    assert b.melodia(melodia, 1) == 6 * len(accordi)
    for k, (basso, quinta, ottava) in enumerate(accordi):
        for nota, q in [(basso, 0), (quinta, 2), (ottava, 3), (quinta, 5)]:
            b.corda(nota, k * 6 + q, 0.4)
    b.bordone(146.83, 0.12)
    b.bordone(220, 0.08)
    scrivi("musica", b.x)


def musica_islam():
    """Le terre dell'Islam: un liuto arabo in maqam hijaz su re (re, mi bemolle, fa diesis, sol, la, si bemolle, do) e un tamburo a cornice."""
    frasi = [
        [(62, 3), (63, 1), (66, 2), (67, 2), (69, 4), (67, 1), (66, 1), (63, 2)],
        [(66, 2), (67, 1), (66, 1), (63, 2), (62, 2), (63, 1), (62, 1), (60, 2), (62, 4)],
        [(69, 3), (70, 1), (69, 2), (67, 2), (66, 1), (67, 1), (69, 2), (67, 4)],
        [(67, 1), (66, 1), (63, 2), (66, 2), (63, 1), (62, 1), (63, 2), (62, 6)],
        [(74, 3), (72, 1), (70, 2), (69, 2), (70, 1), (72, 1), (70, 1), (69, 1), (67, 4)],
        [(69, 2), (70, 1), (69, 1), (67, 2), (66, 2), (67, 1), (66, 1), (63, 2), (66, 4)],
        [(62, 1), (63, 1), (66, 1), (67, 1), (69, 4), (70, 1), (69, 1), (67, 1), (66, 1), (63, 4)],
        [(66, 2), (63, 1), (62, 1), (60, 2), (63, 2), (62, 8)],
    ]
    b = Brano(0.25, 16 * len(frasi))
    for k, frase in enumerate(frasi):
        assert sum(d for _, d in frase) == 16
        q = k * 16
        for midi, d in frase:
            b.corda(midi, q, 1, lunga=1.3, spegni=2.6, pendenza=1)
            # le note lunghe tremano, come con il plettro
            if d >= 4:
                for t in range(2, d):
                    b.corda(midi, q + t, 0.35, lunga=1.3, spegni=2.6, pendenza=1)
            q += d
        for t in (0, 8):
            b.corda(50, k * 16 + t, 0.45)
        # ritmo maqsum: dum tek, tek dum, tek
        for t, grave in [(0, 1), (2, 0), (6, 0), (8, 1), (12, 0)]:
            if grave:
                b.suona("dum", k * 16 + t, 0.9, 0.4, lambda t: onda(105 - 60 * t, t) * math.exp(-11 * t))
            else:
                b.suona("tek", k * 16 + t, 0.28, 0.12, lambda t: random.uniform(-1, 1) * math.exp(-45 * t))
    b.bordone(146.83, 0.1)
    b.bordone(220, 0.05)
    scrivi("musica-islam", b.x)


def musica_peste():
    """La peste nera: un carillon ossessivo in sette tempi, bassi che pulsano come un cuore, e semitoni che non si risolvono mai."""
    carillon = [
        (81, 80, 76, 72, 76, 80, 77), (81, 80, 76, 72, 76, 80, 77),
        (81, 78, 75, 72, 75, 78, 77), (80, 77, 74, 71, 74, 77, 76),
    ]
    bassi = [45, 45, 42, 41]
    giri = 3
    b = Brano(0.21, 14 * len(carillon) * giri)
    campanella = dict(lunga=1.1, armoniche=(1, 3, 6), pendenza=1.4, spegni=2.2)
    for g in range(giri):
        for k, giro in enumerate(carillon):
            inizio = (g * len(carillon) + k) * 14
            for t in range(14):
                b.corda(giro[t % 7], inizio + t, 0.5 if t % 7 else 0.75, **campanella)
                # dal secondo giro una seconda voce, un semitono sopra, disturba la prima
                if g and t % 7 in (2, 5):
                    b.corda(giro[t % 7] + 1, inizio + t + 0.5, 0.2 + 0.12 * g, **campanella)
            for t in (0, 7):
                # due colpi vicini: il cuore
                for scarto, forza in ((0, 1.1), (1.3, 0.75)):
                    b.suona("cuore", inizio + t + scarto, forza, 0.35, lambda t: onda(88 - 70 * t, t) * math.exp(-13 * t))
            for t in range(0, 14, 2):
                b.corda(bassi[k], inizio + t, 0.42, lunga=0.7, spegni=4, pendenza=0.8)
    # un respiro stonato che sale e scende
    b.bordone(220, 0.07, giri=giri, battito=0.6)
    b.bordone(233.08, 0.06, giri=giri * 2, battito=0.8)
    b.bordone(311.13, 0.035, giri=giri * 3, battito=0.9)
    # un soffio di rumore cresce fino alla fine e si spegne di colpo
    for i, r in enumerate(fruscio(b.n, 3)):
        t = i / b.n
        b.x[i] += 0.5 * r * t ** 3 * min(1, (1 - t) * 30)
    scrivi("musica-peste", b.x)


if __name__ == "__main__":
    # i brani sono indipendenti: si calcolano insieme
    import multiprocessing
    lavori = [multiprocessing.get_context("fork").Process(target=f) for f in (musica, musica_islam, musica_peste)]
    for l in lavori:
        l.start()
    for l in lavori:
        l.join()
        assert l.exitcode == 0
