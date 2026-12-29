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


# Musica di sottofondo: melodia originale in modo dorico per un liuto e un bordone. Le note sono (MIDI, crome), sei crome a battuta.
CROMA = 0.36
MELODIA = [
    (62, 2), (65, 1), (69, 3), (67, 2), (65, 1), (64, 3), (65, 2), (64, 1), (62, 2), (60, 1), (62, 6),
    (62, 2), (65, 1), (69, 2), (71, 1), (72, 2), (71, 1), (69, 3), (67, 1), (65, 1), (64, 1), (65, 2), (64, 1), (62, 6),
    (69, 2), (69, 1), (72, 3), (71, 2), (69, 1), (67, 3), (69, 2), (67, 1), (65, 2), (64, 1), (65, 3), (64, 3),
    (62, 2), (65, 1), (69, 3), (67, 2), (65, 1), (64, 2), (62, 1), (60, 2), (62, 1), (64, 2), (60, 1), (62, 6),
]
RE, DO, FA, SOL, LA = (50, 57, 62), (48, 55, 60), (53, 57, 60), (55, 59, 62), (45, 52, 57)
ACCORDI = [RE, DO, RE, RE, RE, FA, DO, RE, FA, SOL, FA, LA, RE, DO, LA, RE]


def musica():
    n = int(HZ * CROMA * 6 * len(ACCORDI))
    durata = n / HZ
    x = [0.0] * n

    def pizzica(midi, inizio, forza):
        hz, i0 = 440 * 2 ** ((midi - 69) / 12), int(inizio * CROMA * HZ)
        for i in range(int(HZ * 1.8)):
            t = i / HZ
            v = sum(onda(hz * k, t) / k ** 1.2 * math.exp(-(1.5 + 1.2 * k) * t) for k in range(1, 6))
            # le code finiscono all'inizio: il brano si ripete senza stacchi
            x[(i0 + i) % n] += forza * v * min(1, i / 60, (HZ * 1.8 - i) / 800)

    assert sum(d for _, d in MELODIA) == 6 * len(ACCORDI)
    quando = 0
    for midi, d in MELODIA:
        pizzica(midi, quando, 1)
        quando += d
    for b, (basso, quinta, ottava) in enumerate(ACCORDI):
        for nota, q in [(basso, 0), (quinta, 2), (ottava, 3), (quinta, 5)]:
            pizzica(nota, b * 6 + q, 0.4)
    # il bordone compie un numero intero di giri, per ricominciare dallo stesso punto
    for hz, forza in [(146.83, 0.12), (220, 0.08)]:
        hz = round(hz * durata) / durata
        for i in range(n):
            x[i] += forza * onda(hz, i / HZ) * (0.75 + 0.25 * onda(4 / durata, i / HZ))
    scrivi("musica", x)


musica()
