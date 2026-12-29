"""Disegna i personaggi (32x34, di tre quarti verso destra) i timbri e il libro (26x26), e scrive MedievalNotary/Ritratti.swift.
Uso, dalla cartella del progetto: python3 Strumenti/ritratti.py [anteprima.ppm]"""
import math, sys

L, A = 32, 34
tela = {}


def rgb(*v):
    return tuple(round(i * 255) for i in v)


def tono(c, f):
    """Lo stesso colore più chiaro (f > 1) o più scuro."""
    return tuple(max(0, min(255, round(i * f))) for i in c)


NERO, NOTTE = rgb(.07, .06, .08), rgb(.09, .07, .06)
FOGLIO, FOGLIO_OMBRA = rgb(.95, .91, .81), rgb(.74, .69, .59)
RUBRICA, OLTREMARE, VERDERAME = rgb(.58, .10, .08), rgb(.13, .25, .52), rgb(.15, .40, .27)
ORO, ORO_OMBRA = rgb(.86, .68, .28), rgb(.58, .41, .14)
OTTONE, BRONZO = rgb(.82, .64, .30), rgb(.50, .34, .16)
VETRO, RIFLESSO = rgb(.10, .16, .18), rgb(.72, .88, .84)
CAPPELLO, CAPPELLO_OMBRA = rgb(.38, .37, .42), rgb(.24, .23, .28)
FERRO, FERRO_OMBRA = rgb(.70, .72, .74), rgb(.42, .44, .48)
CHIARA, OLIVA, BRUNA, PALLIDA = rgb(.88, .67, .50), rgb(.80, .58, .41), rgb(.68, .46, .31), rgb(.88, .75, .66)


def dentro(p, x, y):
    si = False
    for (x1, y1), (x2, y2) in zip(p, p[1:] + p[:1]):
        if (y1 > y) != (y2 > y) and x < (x2 - x1) * (y - y1) / (y2 - y1) + x1:
            si = not si
    return si


def forma(*p):
    return {(x, y) for y in range(A) for x in range(L) if dentro(list(p), x + .5, y + .5)}


def cerchio(cx, cy, r, schiaccia=1):
    return {(x, y) for y in range(A) for x in range(L) if math.hypot(x + .5 - cx, (y + .5 - cy) / schiaccia) <= r}


def stendi(area, colore):
    """Riempie un'area dopo averle dato un contorno scuro di un pixel."""
    for x, y in area:
        for dx, dy in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)):
            tela[x + dx, y + dy] = NERO
    for x, y in area:
        tela[x, y] = colore(x, y)


def sfuma(valore, chiaro, scuro):
    """Chiaro sopra 1, scuro sotto 0, a scacchi nel mezzo."""
    return lambda x, y: chiaro if (v := valore(x, y)) > 1 or (v > 0 and (x + y) % 2) else scuro


def tratto(colore, *punti):
    for p in punti:
        tela[p] = colore


# ---- pezzi comuni

def busto(c, pieghe=True, largo=0):
    """Le spalle, in luce a sinistra."""
    stendi(forma((2 - largo, 34), (2.5 - largo, 29.5), (5, 26), (11, 23.5), (20, 23.5), (25.5, 25.5), (28.5 + largo, 29), (29.5 + largo, 34)),
           sfuma(lambda x, y: (10 - x + (y - 26) * .3) / 4, tono(c, 1.4), c))
    if pieghe:
        tratto(NERO, (7, 30), (7, 31), (6, 32), (6, 33), (24, 29), (25, 30), (25, 31), (26, 32), (26, 33))


def viso(pelle, ciglia, bocca=0, anziano=False, donna=False, collo=True, iride=NOTTE):
    ombra, fondo = tono(pelle, .74), tono(pelle, .52)
    if collo:
        stendi(forma((12, 19), (19, 19), (19.5, 26), (12, 26)), lambda x, y: ombra)
    mento = 22.6 if donna else 23.4
    stendi(forma((10, 8), (21, 8), (22.2, 11), (22, 15), (22.4, 17), (21.4, 20.4), (19, mento), (15.5, mento), (11.8, 20.5), (10, 16)),
           sfuma(lambda x, y: (x - 9.5 + (17 - y) * .28) / 2.2 if y > 9 else 0, pelle, ombra))
    # occhi: palpebra, bianco, iride verso destra
    tratto(NERO, (13, 13), (14, 13), (15, 13), (19, 13), (20, 13))
    tratto(FOGLIO, (13, 14), (13, 15), (19, 14), (19, 15))
    tratto(iride, (14, 14), (15, 14), (14, 15), (15, 15), (20, 14), (20, 15))
    tratto(FOGLIO, (14, 14))
    tratto(ombra, (13, 16), (14, 16), (15, 16), (19, 16), (20, 16))
    if donna:
        tratto(NERO, (12, 13), (21, 13))
        tratto(ciglia, (13, 11), (14, 11), (15, 11), (19, 11), (20, 11))
        tratto(tono(pelle, .9)[:1] + tono(pelle, .78)[1:], (12, 18), (13, 18), (13, 17), (21, 18))
    else:
        tratto(ciglia, (12, 12), (13, 11), (14, 11), (15, 11), (16, 12), (19, 12), (20, 11), (21, 11))
    # naso
    if donna:
        tratto(ombra, (17, 15), (18, 16), (17, 18))
        tratto(fondo, (18, 17))
    else:
        tratto(ombra, (17, 13), (17, 14), (17, 15), (16, 17), (18, 16))
        tratto(tono(pelle, 1.12), (18, 14), (18, 15), (17, 16), (17, 17))
        tratto(fondo, (19, 16), (19, 17), (17, 18), (18, 18), (16, 18))
    if anziano:
        tratto(ombra, (14, 9), (15, 9), (16, 9), (17, 9), (18, 9), (12, 17), (13, 18), (21, 17))
    # bocca: 0 seria, 1 sorriso
    labbro = rgb(.62, .22, .19) if donna else rgb(.42, .18, .15)
    tratto(labbro, (16, 20), (17, 20), (18, 20), (19, 20))
    if donna:
        tratto(labbro, (17, 21), (18, 21))
    else:
        tratto(ombra, (17, 21), (18, 21))
    if bocca:
        tratto(labbro, (15, 19), (20, 19))


def orecchio(pelle):
    stendi({(9, 14), (9, 15), (9, 16), (10, 14), (10, 15), (10, 16), (10, 17)}, lambda x, y: pelle)
    tratto(tono(pelle, .55), (10, 15), (10, 16))


def barba(c, *punti, bocca=True):
    """Barba a ciocche, con i baffi sopra la bocca."""
    chiara, scura = tono(c, 1.35), tono(c, .72)
    area = forma(*punti)
    sopra = {(x, y - 1): tela.get((x, y - 1)) for x, y in area if (x, y - 1) not in area}
    stendi(area, lambda x, y: chiara if (x * 2 + y) % 7 == 0 else scura if (x * 2 + y) % 7 == 3 or x > 20 else c)
    tela.update(sopra)
    tratto(c, *((x, 19) for x in range(15, 21)))
    tratto(chiara, (16, 19), (19, 19))
    if bocca:
        tratto(rgb(.45, .17, .14), (17, 20), (18, 20), (19, 20))


def turbante(c, area, riga=None):
    """Fasce che si incrociano sulla fronte."""
    scura = tono(c, .74)

    def colore(x, y):
        f = y + (x - 17) * (.55 if x < 17 else -.45)
        if riga and int(f // 2.4) % 2:
            return riga if x < 21 else tono(riga, .7)
        return scura if f % 3.4 < 1 or x > 22 else c
    stendi(area, colore)


def maglia(area):
    """Maglia di ferro."""
    stendi(area, lambda x, y: tono(FERRO, .82) if (x + y) % 2 and y % 3 else FERRO_OMBRA if y % 3 else tono(FERRO_OMBRA, .7))


# ---- l'Occidente latino

def chierico():
    c = rgb(.25, .23, .29)
    busto(c)
    viso(CHIARA, rgb(.32, .21, .13), collo=True)
    # chierica: cranio rasato e corona di capelli
    h = rgb(.40, .26, .15)
    stendi(forma((10.5, 9), (11, 5.5), (14, 3.4), (18, 3.4), (21, 5.5), (22, 9)), sfuma(lambda x, y: (18 - x + (6 - y)) / 3, tono(CHIARA, 1.08), tono(CHIARA, .84)))
    stendi(forma((8, 9), (9.5, 6.8), (13, 7.4), (18, 7.4), (21.5, 6.8), (23, 9.5), (22.5, 11), (20, 9.4), (13, 9.4), (11.5, 12), (11, 18), (9, 17), (8, 13)),
           lambda x, y: tono(h, 1.4) if (x + y // 2) % 4 == 0 else h if (x + y) % 3 else tono(h, .7))
    orecchio(CHIARA)
    # colletto e abbottonatura
    stendi(forma((11.5, 23.5), (20.5, 23.5), (21, 25.5), (17.5, 28), (11, 25.5)), lambda x, y: FOGLIO if x < 18 else FOGLIO_OMBRA)
    tratto(NERO, (17, 24), (17, 25), (17, 26), (17, 28))
    tratto(tono(c, 1.8), (17, 30), (17, 32))


def cappuccio(c, chiuso=False):
    """Il dietro del cappuccio: il viso ci va sopra, poi l'orlo."""
    stendi(forma((6, 25), (5.5, 13), (7.5, 6), (12, 2), (17, 1.2), (21.5, 3), (24.5, 8), (25.5, 14), (25, 21), (22.5, 26), (14, 27)),
           sfuma(lambda x, y: (12 - x + (10 - y) * .35) / 4, tono(c, 1.35), c))


def monaco():
    c = rgb(.38, .26, .17)
    busto(c)
    cappuccio(c)
    stendi(forma((9, 9), (12, 6), (20, 6), (23, 9), (23, 20), (20, 24), (12, 24), (9, 19)), lambda x, y: tono(c, .42))
    viso(CHIARA, rgb(.70, .67, .61), anziano=True, collo=False)
    tratto(tono(CHIARA, .52), *((x, 8) for x in range(10, 21)))
    barba(rgb(.66, .63, .57), (10.5, 17.5), (13, 20), (15, 19), (20.5, 19), (22.5, 17.5), (22.5, 23), (19.5, 28), (16.5, 30), (13, 27), (11, 23))
    # cordone e croce di legno
    tratto(OTTONE, (9, 27), (10, 28), (11, 29), (12, 30), (22, 27), (21, 28), (20, 29), (19, 30))
    stendi({(15, 31), (15, 32), (15, 33), (14, 32), (16, 32)}, lambda x, y: OTTONE)


def occhiali(c, pelle):
    """Montatura sottile, staccata dagli occhi, con gli angoli smussati."""
    for x0, x1 in ((11, 16), (18, 22)):
        tratto(pelle, *((x, 12) for x in range(x0 + 1, x1)))
        tratto(c, *((x, y) for x in range(x0 + 1, x1) for y in (11, 17)), *((x, y) for x in (x0, x1) for y in range(12, 17)))
    tratto(c, (17, 13), (10, 13), (9, 13))
    tratto(rgb(1, .96, .90), (12, 12), (21, 12))


def studiosa():
    h, c = rgb(.55, .23, .13), OLTREMARE
    ciocche = lambda x, y: tono(h, 1.45) if (x * 2 - y) % 9 == 0 else tono(h, .68) if (x * 2 - y) % 9 in (4, 5) else h
    stendi(forma((5.5, 25), (6, 11), (9, 5), (14, 2), (19, 2), (23.5, 5.5), (25, 12), (24.5, 20), (25.5, 25), (22, 27), (8, 27)), ciocche)
    busto(c)
    viso(CHIARA, tono(h, .8), bocca=1, donna=True)
    # frangia di lato
    stendi(forma((9, 15), (8.5, 7), (13, 4), (19, 4), (23, 7.5), (23.2, 12), (21, 9.5), (16, 7.5), (12.5, 10), (11, 15)), ciocche)
    occhiali(ORO_OMBRA, CHIARA)
    # camicia, giacca, penna
    stendi(forma((12, 24), (19.5, 24), (20.5, 26), (17, 33), (11.5, 26)), lambda x, y: FOGLIO if x < 17 else FOGLIO_OMBRA)
    tratto(tono(CHIARA, .74), (15, 24), (16, 24), (17, 24), (16, 25))
    tratto(NERO, (16, 26), (16, 27), (16, 28), (16, 29))
    tratto(ORO, (24, 28), (24, 29), (24, 30))
    tratto(tono(c, 1.6), (22, 31), (23, 31), (24, 31), (25, 31))


def umanista():
    c, r = rgb(.42, .14, .12), RUBRICA
    chiaro = tono(r, 1.3)
    # la falda del cappuccio che scende dietro la spalla
    stendi(forma((5, 6), (11, 7), (11, 22), (9.5, 32), (4.5, 32), (5, 20)), lambda x, y: tono(r, .62) if x in (7, 9) and y > 10 else chiaro if x < 6 else r)
    busto(c)
    stendi(forma((4.5, 24), (10, 22), (9.5, 32.5), (4.5, 32.5)), lambda x, y: tono(r, .62) if x == 7 else chiaro if x < 6 else r)
    viso(CHIARA, rgb(.25, .16, .10), collo=True)
    h = rgb(.27, .17, .11)
    stendi(forma((9, 9), (12, 9), (11.6, 14), (10.6, 20), (8.6, 20)), lambda x, y: h if (x + y) % 3 else tono(h, 1.6))
    # berretto
    stendi(forma((5, 8), (6.5, 3.5), (11, 1), (19, 1), (25, 3.5), (26.5, 7.5), (24, 9), (8, 9)), sfuma(lambda x, y: (15 - x + (4 - y)) / 4, chiaro, r))
    stendi(forma((5, 7.5), (15, 6.5), (26, 7.5), (26, 10), (15, 9.6), (5.5, 10.5)), lambda x, y: tono(r, .62) if y > 8 else r)
    tratto(tono(r, .55), (11, 3), (12, 4), (13, 5), (19, 3), (19, 4), (20, 5))
    tratto(ORO, (21, 7), (22, 7), (21, 8), (22, 8))
    # colletto bianco
    stendi(forma((11.5, 23), (20.5, 23), (21, 25.5), (12, 26)), lambda x, y: FOGLIO if x < 18 else FOGLIO_OMBRA)
    tratto(ORO, (17, 28), (17, 30), (17, 32))


def studioso():
    h, c = rgb(.60, .58, .55), rgb(.20, .38, .29)
    busto(c)
    viso(CHIARA, tono(h, .8), anziano=True)
    ciocche = lambda x, y: tono(h, 1.3) if (x + y * 2) % 5 == 0 else tono(h, .7) if (x + y * 2) % 5 == 3 else h
    # stempiato, capelli ai lati
    stendi(forma((10, 9), (11, 5), (15, 3.4), (19, 3.8), (21.6, 6), (22, 9)), sfuma(lambda x, y: (18 - x + (6 - y)) / 3, tono(CHIARA, 1.08), tono(CHIARA, .9)))
    stendi(forma((8, 17), (7.5, 9), (9.5, 4.5), (14, 2.4), (19, 2.6), (15, 5), (12.5, 8), (11.5, 13), (11, 18)), ciocche)
    orecchio(CHIARA)
    occhiali(rgb(.20, .16, .16), CHIARA)
    # baffi
    for x, y in forma((13.6, 20.4), (15.5, 18.6), (20.5, 18.6), (22, 20.4), (20, 20), (15, 20)):
        tela[x, y] = ciocche(x, y)
    # camicia, cravatta, risvolti
    stendi(forma((12, 24), (19.5, 24), (21, 26), (17.5, 34), (12, 26)), lambda x, y: FOGLIO if x < 18 else FOGLIO_OMBRA)
    stendi(forma((15.6, 25), (18, 25), (19, 32), (17, 34), (15.6, 32)), lambda x, y: RUBRICA if (x + y) % 4 else tono(RUBRICA, 1.5))
    tratto(tono(c, 1.7), (11, 28), (12, 29), (13, 30), (13, 31), (22, 28), (21, 30))


def soldato():
    busto(RUBRICA)
    # croce d'oro sulla sopravveste
    tratto(ORO, *((17, y) for y in range(28, 34)), *((18, y) for y in range(28, 34)), *((x, 30) for x in range(14, 22)))
    maglia(forma((7, 26), (6.5, 10), (10, 6), (22, 6), (25, 10), (24.5, 26), (17, 28.5)))
    viso(CHIARA, rgb(.36, .22, .12), collo=False)
    maglia(forma((9.5, 16), (11.5, 19), (13, 22), (21, 22), (22.5, 19), (24, 16), (24.5, 26), (17, 28.5), (8, 26)))
    # elmo conico con il nasale
    stendi(forma((7, 9.5), (8.5, 5.5), (12.5, 2), (17, .9), (21, 2.4), (24, 6), (25, 9.5)), sfuma(lambda x, y: (15.5 - x + (5 - y) * .5) / 4, FERRO, FERRO_OMBRA))
    stendi(forma((6.5, 8), (25.5, 8), (25.5, 10.4), (6.5, 10.4)), lambda x, y: ORO if y < 9 else ORO_OMBRA)
    stendi(forma((17, 9), (19, 9), (19, 17.6), (17, 17.6)), lambda x, y: FERRO if x < 18 else FERRO_OMBRA)
    tratto(NERO, (9, 9), (13, 9), (21, 9), (24, 9))
    tratto(tono(FERRO, 1.3), (12, 4), (11, 5), (11, 6))


def dama():
    v = VERDERAME
    busto(v)
    # velo dietro, soggolo intorno al viso
    stendi(forma((4.5, 28), (5.5, 12), (8, 5), (13, 1.5), (19, 1.5), (23.5, 4.5), (25.5, 11), (27, 28), (17, 25)),
           lambda x, y: FOGLIO_OMBRA if x > 22 or (x * 3 + y) % 13 == 0 or y > 24 and x % 3 == 0 else FOGLIO)
    viso(OLIVA, rgb(.25, .15, .10), bocca=1, donna=True, collo=False, iride=rgb(.16, .30, .20))
    stendi(forma((9.5, 14), (11, 15), (12.5, 20), (16, 23), (19, 23), (21.5, 20), (22.5, 15), (24, 15), (23.5, 25), (17, 29), (10, 26)),
           lambda x, y: FOGLIO_OMBRA if (y + abs(x - 17) // 2) % 4 == 0 or x > 21 else FOGLIO)
    # cerchietto con pietre
    stendi(forma((9, 7), (23.5, 7), (23.5, 9.4), (9, 9.4)), lambda x, y: ORO if y < 8 else ORO_OMBRA)
    tratto(RUBRICA, (12, 8), (17, 8), (18, 8), (22, 8)); tratto(rgb(.45, .75, .62), (14, 8), (20, 8))
    # bordo ricamato e spilla
    tratto(ORO, *((x, 31 if x % 2 else 30) for x in range(9, 26)))
    stendi(cerchio(17.5, 29.5, 1.6), lambda x, y: ORO if x + y < 47 else RUBRICA)


def mercante():
    b, c, pelo = rgb(.19, .36, .50), rgb(.60, .39, .12), rgb(.45, .30, .19)
    busto(c, largo=1)
    viso(OLIVA, rgb(.28, .17, .10), bocca=1)
    h = rgb(.34, .21, .12)
    stendi(forma((8.5, 9), (11.6, 9), (11.6, 18), (9, 19)), lambda x, y: h if (x + y) % 3 else tono(h, 1.5))
    barba(h, (10.5, 17), (12.5, 20), (15, 19), (20.5, 19), (22.6, 17.4), (22.4, 21), (19.5, 25.4), (15.5, 25.4), (11.5, 22))
    # cappello floscio con la piuma
    stendi(forma((4.5, 7), (6, 3), (11, .9), (20, .9), (26, 3), (27, 6), (24, 8), (8, 8)), sfuma(lambda x, y: (14 - x + (4 - y)) / 4, tono(b, 1.35), b))
    stendi(forma((6, 7), (25, 7), (25.4, 9.6), (6, 9.6)), lambda x, y: tono(b, .68))
    stendi(forma((20, 8), (22, 3), (27, 1.2), (30, 1.5), (27, 4), (24, 6.5), (22, 9)), lambda x, y: FOGLIO if x + y > 27 else FOGLIO_OMBRA)
    tratto(ORO, (20, 8), (21, 8), (20, 7), (21, 7))
    # bavero di pelliccia e catena
    for lato in (forma((7, 25), (11, 23), (16.6, 33), (16.6, 34), (11, 34)), forma((20, 23), (25, 25), (22, 34), (17.6, 34))):
        stendi(lato, lambda x, y: tono(pelo, 1.4) if (x * 3 + y * 5) % 7 < 2 else pelo if (x + y) % 3 else tono(pelo, .65))
    tratto(ORO, (12, 27), (13, 29), (14, 31), (22, 27), (21, 29), (20, 31), (17, 33), (18, 33))


# ---- le terre dell'Islam

def orli(c):
    """La veste aperta con l'orlo ricamato."""
    for i in range(9):
        tratto(c if i % 2 else tono(c, .7), (13 + i // 2, 25 + i), (22 - i // 2, 25 + i))


def cadi():
    b = rgb(.72, .70, .66)
    busto(VERDERAME, largo=1)
    orli(ORO)
    viso(OLIVA, tono(b, .85), anziano=True, collo=False)
    orecchio(OLIVA)
    barba(b, (10.5, 17), (12.5, 20), (15, 19), (20.5, 19), (22.6, 17.4), (22.8, 23), (20, 29), (17, 32), (13.5, 28), (11, 23))
    turbante(FOGLIO, forma((5.5, 8), (5, 4.5), (8.5, 1.5), (14, .9), (21, .9), (26, 2.5), (27.5, 6), (25.5, 9.5), (21, 10.6), (14, 10.6), (8, 10)))
    tratto(VERDERAME, (15, 1), (16, 1), (17, 1), (18, 1))


def sapiente():
    b, c = rgb(.24, .17, .13), rgb(.62, .42, .13)
    # il capo libero del turbante sulla spalla
    busto(c)
    stendi(forma((6, 8), (10, 9), (10, 22), (8.6, 31), (5, 31), (5.6, 20)), lambda x, y: tono(OLTREMARE, .65) if x == 8 else tono(OLTREMARE, 1.4) if y in (28, 29) else OLTREMARE)
    viso(BRUNA, b, bocca=1)
    orecchio(BRUNA)
    barba(b, (11, 18.4), (13.5, 20.6), (15, 19), (20.5, 19), (22.4, 18), (21.8, 21.5), (19.4, 26), (16.6, 26), (13, 22.6))
    turbante(tono(OLTREMARE, 1.25), forma((6.5, 8), (7, 4.5), (11, 2), (17, 1.4), (22, 2.2), (25.4, 5), (25.4, 8.4), (21, 10.4), (14, 10.4), (9, 10)))
    stendi(forma((10.6, 24), (13, 24), (17, 29), (20, 25), (21.6, 25), (17.6, 32), (16.4, 32)), lambda x, y: FOGLIO)
    # il calamo
    stendi({(24, 26), (24, 27), (24, 28), (25, 24), (25, 25), (26, 22), (26, 23)}, lambda x, y: OTTONE)


def velata(v, c, pelle, orlo, ciglia, triste=False):
    busto(c)
    stendi(forma((5, 29), (6, 12), (8.5, 5), (13, 1.6), (19, 1.6), (23.5, 5), (25.5, 12), (26, 29), (17, 32)),
           sfuma(lambda x, y: (12 - x + (9 - y) * .3) / 4, tono(v, 1.45), v))
    stendi(forma((9.5, 8), (13, 5.4), (19, 5.4), (22.6, 8), (23, 19), (19.5, 24), (14.5, 24), (10, 19)), lambda x, y: tono(v, .6))
    viso(pelle, ciglia, bocca=not triste, donna=True, collo=False)
    # il velo gira sotto il mento
    stendi(forma((9, 19), (12, 20), (15, 23.4), (19.5, 23.4), (22, 20), (24, 18), (24.5, 27), (18, 30), (8, 27)),
           lambda x, y: tono(v, 1.45) if (y * 2 - x) % 9 == 0 else tono(v, .7) if (y * 2 - x) % 9 == 4 else v)
    # orlo sulla fronte
    stendi(forma((9.6, 9), (12, 6.4), (16, 5.6), (20, 6.4), (22.8, 9), (22.6, 10), (19.5, 8.4), (13, 8.4), (10, 10.4)), lambda x, y: orlo if (x + y) % 3 else tono(orlo, .7))
    if triste:
        tratto(tono(pelle, .74), (13, 11), (19, 11))
        tratto(ciglia, (13, 12), (20, 12))
        tratto(rgb(.70, .86, .92), (13, 17), (13, 18), (13, 19))
        tratto(tono(pelle, .74), (16, 20), (19, 20))
        tratto(rgb(.50, .24, .22), (16, 21), (19, 21), (17, 20), (18, 20))
        tratto(pelle, (17, 21), (18, 21))


def copista():
    velata(rgb(.14, .46, .47), rgb(.50, .20, .30), OLIVA, ORO, rgb(.18, .11, .08))
    # la penna d'oca
    stendi(forma((25, 33), (26, 25), (28, 19), (30.4, 17), (30, 23), (28, 28), (26.4, 33)), lambda x, y: FOGLIO if (x + y) % 4 else FOGLIO_OMBRA)


def lutto():
    velata(rgb(.21, .20, .25), rgb(.28, .26, .32), PALLIDA, rgb(.60, .60, .64), rgb(.30, .22, .20), triste=True)


def mercante_oriente():
    c, b = rgb(.44, .29, .50), rgb(.17, .13, .12)
    busto(c, largo=1)
    orli(ORO)
    viso(BRUNA, b, bocca=1)
    orecchio(BRUNA)
    tratto(ORO, (9, 18), (9, 19))
    barba(b, (10.6, 17), (12.5, 20), (15, 19), (20.5, 19), (22.6, 17.4), (22.6, 21), (19.6, 26), (15.4, 26), (11.6, 22))
    turbante(FOGLIO, forma((6, 8), (6, 4.6), (10, 2), (16, 1.2), (22, 2), (26, 4.6), (26, 8.4), (21, 10.4), (14, 10.4), (9, 10)), riga=RUBRICA)
    stendi(cerchio(18, 8, 1.5), lambda x, y: rgb(.30, .70, .55) if x + y > 24 else rgb(.70, .92, .80))


def mamelucco():
    b = rgb(.20, .15, .12)
    busto(RUBRICA)
    tratto(ORO, *((x, 32 if x % 2 else 31) for x in range(8, 26)))
    maglia(forma((7, 27), (6.5, 11), (10, 7), (22, 7), (25, 11), (24.5, 27), (17, 30)))
    viso(OLIVA, b, collo=False)
    barba(b, (10.5, 17), (13, 20), (15, 19), (20.5, 19), (22.6, 17.4), (22, 21), (19.4, 25), (15.4, 25), (11.6, 21.6))
    # elmo a punta con la fascia d'oro
    stendi(forma((7.5, 9), (8.5, 6.4), (12, 4.6), (15.6, 2.8), (16.4, .9), (17.6, .9), (18.4, 2.8), (21.5, 4.6), (24.4, 6.4), (25, 9)),
           lambda x, y: tono(FERRO, 1.2) if x == 12 else FERRO_OMBRA if x > 19 or x in (10, 15) else FERRO)
    stendi(forma((7, 8), (25.4, 8), (25.4, 10.6), (7, 10.6)), lambda x, y: ORO if (x + y * 2) % 4 else ORO_OMBRA)
    tratto(ORO, (16, 1), (17, 1), (16, 2), (17, 2))


# ---- la peste nera

def becchino():
    c, p = rgb(.36, .32, .26), rgb(.68, .64, .56)
    # il manico della pala
    stendi(forma((27.5, 2), (30, 2), (30, 34), (27.5, 34)), lambda x, y: BRONZO if x < 29 else tono(BRONZO, .7))
    stendi(forma((26, 1), (31, 1), (31, 3.6), (26, 3.6)), lambda x, y: BRONZO)
    busto(tono(c, .8))
    cappuccio(c)
    stendi(forma((9, 9), (12, 6), (20, 6), (23, 9), (23, 20), (20, 24), (12, 24), (9, 19)), lambda x, y: tono(c, .35))
    viso(OLIVA, rgb(.20, .14, .10), anziano=True, collo=False)
    tratto(tono(OLIVA, .55), *((x, y) for x in range(10, 22) for y in (8, 9)))
    # la pezza su naso e bocca
    stendi(forma((9.6, 18), (15, 17.6), (18, 16.4), (20, 17.6), (23, 17.6), (23, 21.5), (19.6, 26), (15.6, 26), (11, 22)),
           lambda x, y: tono(p, .7) if (y * 2 + abs(x - 18)) % 7 == 0 or x > 21 else p)
    tratto(tono(p, .55), (14, 20), (15, 21), (13, 22), (18, 23))
    # rappezzi
    tratto(OTTONE, (9, 5), (10, 6), (9, 7), (11, 7), (10, 30), (11, 31), (12, 30))


def dottore(cuoio, cuoio_ombra, abito, luce):
    # mantello, cappuccio, colletto
    stendi(forma((1, 34), (1.5, 29), (4, 24.5), (8, 22), (20, 22), (24, 25), (26.5, 29), (27, 34)),
           sfuma(lambda x, y: (x - 19 - (y - 24) * .25) / 2.5, luce, abito))
    for x, y in ((8, 28), (8, 29), (7, 30), (7, 31), (7, 32), (6, 33), (19, 29), (20, 30), (20, 31), (21, 32), (21, 33)):
        tela[x, y] = NERO
    stendi(forma((4, 9), (12, 9), (14, 22), (7, 23), (4.5, 20), (3, 16), (3, 12)), sfuma(lambda x, y: (6.5 - x) / 2, luce, abito))
    stendi(forma((4, 21), (8, 19.5), (14, 21), (20, 20), (22, 22), (20, 25), (14, 27), (7, 25.5)),
           sfuma(lambda x, y: (23.5 - y) / 2, luce, abito))

    # maschera: il becco nasce dalla fronte e si incurva fino alla punta
    maschera = forma((9, 9), (18, 9), (21, 10.2), (24.5, 12.2), (27.5, 15), (29.5, 18.5), (30.6, 22), (31, 26),
                     (28, 23.6), (24.5, 22), (20.5, 21.2), (16, 21.6), (12, 21), (9.5, 17.5))

    def dorso(x):
        return 10 if x < 19 else 10 + (x - 19) ** 1.45 * .32

    stendi(maschera, sfuma(lambda x, y: (dorso(x) + 7.5 - y) / 2.4, cuoio, cuoio_ombra))
    # la piega del becco con le cuciture, e i fori per l'aria
    for x in range(19, 28):
        y = round(18 + max(0, x - 20) ** 1.6 * .11)
        tela[x, y] = NERO
        if x % 2 and (x, y + 1) in maschera:
            tela[x, y + 1] = NERO
    for p in ((23, 14), (25, 15)):
        tela[p] = NERO
    # cinghia e occhiale tondo
    tratto(BRONZO, *((x, 14) for x in range(9, 12)))
    tratto(NERO, *((x, 15) for x in range(9, 12)))
    occhio = cerchio(14.5, 14.5, 3.7)
    stendi(occhio, lambda x, y: OTTONE if x + y < 29 else BRONZO)
    for x, y in cerchio(14.5, 14.5, 2.6):
        tela[x, y] = VETRO
    for p in ((13, 13), (14, 13), (13, 14)):
        tela[p] = RIFLESSO

    # cappello: tesa larga con le punte appena cadenti, cupola, nastro
    stendi(forma((1, 10.4), (3.5, 8.2), (7, 7), (18, 7), (22.5, 7.6), (26, 9), (22, 9.8), (7, 9.8), (3.5, 10.2)),
           lambda x, y: CAPPELLO if y < 9 else CAPPELLO_OMBRA)
    stendi(forma((8, 1.8), (12, 1), (17.5, 1.6), (18.2, 7), (6.8, 7)), sfuma(lambda x, y: (11.5 - x + y * .4) / 3, CAPPELLO, CAPPELLO_OMBRA))
    for x in range(7, 18):
        tela[x, 5] = RUBRICA; tela[x, 6] = RUBRICA
    # fibbia del mantello
    for p in ((14, 24), (15, 24), (14, 25), (15, 25)):
        tela[p] = OTTONE
    tela[15, 25] = BRONZO


# ---- i timbri

SEGNI = {
    "registrato": ["......xx", ".....xxx", "x...xxx.", "xx.xxx..", "xxxxx...", ".xxx....", "..x....."],
    "respinto": ["xx...xx", "xxx.xxx", ".xxxxx.", "..xxx..", ".xxxxx.", "xxx.xxx", "xx...xx"],
    "nonProvato": [".xxxx.", "xx..xx", "....xx", "..xxx.", "..xx..", "......", "..xx.."],
}


def timbro(segno, c):
    """Manico di legno tornito, ghiera d'ottone, piastra colorata con il segno."""
    legno = rgb(.56, .34, .18)
    tornito = sfuma(lambda x, y: (13.5 - x) / 3, tono(legno, 1.4), legno)
    stendi(forma((11, 8), (15, 8), (15, 11), (18, 14), (8, 14), (11, 11)), tornito)
    stendi(cerchio(13, 5.5, 4.75, .95), lambda x, y: tono(legno, .72) if x + y > 21 else tornito(x, y))
    tratto(tono(legno, 1.9), (10, 3), (11, 3), (10, 4))
    stendi(forma((6, 13), (20, 13), (20, 15), (6, 15)), lambda x, y: BRONZO if x > 16 or y > 13 else ORO)
    stendi(forma((1, 16), (25, 16), (25, 25), (1, 25)), lambda x, y: tono(c, 1.45) if y == 16 or x == 1 else tono(c, .66) if y == 24 or x == 24 else c)
    righe = SEGNI[segno]
    x0 = 13 - len(righe[0]) // 2
    tratto(FOGLIO, *((x0 + x, 17 + y) for y, r in enumerate(righe) for x, k in enumerate(r) if k == "x"))


def libro():
    """Codice chiuso: cuoio blu, cornice e croce d'oro, borchie, pagine e fermagli."""
    c = OLTREMARE
    # la coperta di sotto, larga come quella di sopra, e il taglio delle pagine
    stendi(forma((2, 24), (24, 24), (24, 25), (2, 25)), lambda x, y: tono(c, .75))
    stendi(forma((4, 20), (23, 20), (23, 24), (4, 24)), lambda x, y: FOGLIO_OMBRA if y % 2 else FOGLIO)
    # la coperta di sopra, con il dorso a sinistra
    stendi(forma((2, 1), (24, 1), (24, 20), (2, 20)), sfuma(lambda x, y: (17 - x - y) / 5, tono(c, 1.4), c))
    stendi(forma((2, 1), (5, 1), (5, 25), (2, 25)), lambda x, y: ORO_OMBRA if y in (4, 10, 16, 22) else tono(c, 1.25) if x == 2 else tono(c, .75))
    # cornice
    tratto(ORO, *((x, 3) for x in range(8, 22)), *((8, y) for y in range(3, 18)))
    tratto(ORO_OMBRA, *((x, 18) for x in range(8, 22)), *((21, y) for y in range(4, 19)))
    # croce trifogliata con una pietra al centro
    tratto(ORO, *((14, y) for y in range(6, 16)), *((x, 10) for x in range(10, 20)), (13, 6), (10, 9), (13, 15))
    tratto(ORO_OMBRA, *((15, y) for y in range(6, 16)), *((x, 11) for x in range(10, 20)), (16, 6), (19, 9), (16, 15), (10, 12), (19, 12))
    tratto(tono(RUBRICA, 1.4), (14, 10)); tratto(RUBRICA, (15, 10), (14, 11), (15, 11))
    tratto(tono(c, .75), *((x, 24) for x in range(6, 24)))
    # borchie agli angoli
    for x, y in ((7, 2), (21, 2), (7, 17), (21, 17)):
        tratto(ORO, (x, y), (x + 1, y), (x, y + 1)); tratto(ORO_OMBRA, (x + 1, y + 1))
    # fermagli
    for x in (10, 18):
        tratto(BRONZO, *((x, y) for y in range(20, 24)), *((x + 1, y) for y in range(20, 24)))
        tratto(ORO, (x, 21), (x + 1, 21))


RITRATTI = {
    "chierico": chierico, "monaco": monaco, "studiosa": studiosa, "umanista": umanista,
    "studioso": studioso, "soldato": soldato, "dama": dama, "mercante": mercante,
    "cadi": cadi, "sapiente": sapiente, "copista": copista, "mercanteOriente": mercante_oriente, "mamelucco": mamelucco,
    "dottore": lambda: dottore(rgb(.80, .63, .42), rgb(.56, .41, .27), rgb(.19, .20, .27), rgb(.34, .35, .43)),
    "dottoreRosso": lambda: dottore(rgb(.60, .38, .25), rgb(.39, .23, .16), rgb(.38, .08, .08), rgb(.58, .17, .14)),
    "dottoreBianco": lambda: dottore(rgb(.94, .91, .84), rgb(.70, .66, .59), rgb(.22, .28, .27), rgb(.38, .46, .43)),
    "becchino": becchino, "lutto": lutto,
}
TIMBRI = {
    "registrato": lambda: timbro("registrato", rgb(.13, .36, .24)),
    "respinto": lambda: timbro("respinto", RUBRICA),
    "nonProvato": lambda: timbro("nonProvato", rgb(.50, .31, .04)),
}
LETTERE = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"


def disegni(quali, larghezza, altezza):
    fatti = {}
    for nome, disegna in quali.items():
        tela.clear()
        disegna()
        fatti[nome] = [[tela.get((x, y)) for x in range(larghezza)] for y in range(altezza)]
    return fatti


fatti, timbri = disegni(RITRATTI, L, A), disegni(TIMBRI, 26, 26)
oggetti = disegni({"libro": libro}, 26, 26)

with open("MedievalNotary/Ritratti.swift", "w") as f:
    f.write("// Generato da Strumenti/ritratti.py: non modificare a mano.\nimport SwiftUI\n\nextension Pixel {\n")
    for firma, gruppo in (("ritratto(_ figura: Figura)", fatti), ("timbro(_ figura: Timbro)", timbri)):
        f.write(f"    static func {firma} -> Pixel {{\n        switch figura {{\n")
        f.writelines(f"        case .{n}: {n}\n" for n in gruppo)
        f.write("        }\n    }\n")
    for nome, righe in (fatti | timbri | oggetti).items():
        colori = {c: LETTERE[i] for i, c in enumerate(dict.fromkeys(c for r in righe for c in r if c))}
        f.write(f"\n    {'' if nome in oggetti else 'private '}static let {nome} = Pixel(righe: [\n")
        f.writelines('        "' + "".join(colori.get(c, ".") for c in r) + '",\n' for r in righe)
        f.write("    ], tinte: [\n")
        voci = [f'"{k}": 0x{r:02X}{g:02X}{b:02X}' for (r, g, b), k in colori.items()]
        f.writelines("        " + ", ".join(voci[i:i + 7]) + ",\n" for i in range(0, len(voci), 7))
        f.write("    ])\n")
    f.write("}\n")

if len(sys.argv) > 1:
    z, fondo, tutti = 8, NOTTE, list(fatti.values())
    with open(sys.argv[1], "wb") as f:
        f.write(b"P6 %d %d 255\n" % (L * z * 6, A * z * 3 + 26 * z))
        for blocco in range(3):
            for y in range(A):
                f.write(b"".join(bytes(c or fondo) * z for r in tutti[blocco * 6:blocco * 6 + 6] for c in r[y]) * z)
        for y in range(26):
            riga = b"".join(bytes(c or FOGLIO) * z for r in (timbri | oggetti).values() for c in r[y])
            f.write((riga + bytes(FOGLIO) * (L * z * 6 - len(riga) // 3)) * z)
