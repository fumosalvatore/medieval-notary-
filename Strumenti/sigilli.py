"""Disegna i due sigilli di cera a pixel e li stampa come righe per Pixel.swift: python3 Strumenti/sigilli.py"""
import math

L, A, CX, CY = 30, 34, 14.5, 13.5
# bordo irregolare, come la cera schiacciata a mano
BORDO = [12.6, 13.2, 12.4, 13.4, 12.8, 12.2, 13.3, 12.7, 13.4, 12.3, 12.9, 13.2]
# segno di notaio: croce trifogliata su gradini
SEGNO = [
    ".....xx.....",
    "....xxxx....",
    ".....xx.....",
    ".x...xx...x.",
    "xxxxxxxxxxxx",
    ".x...xx...x.",
    ".....xx.....",
    ".....xx.....",
    "....xxxx....",
    "...xx..xx...",
    "..xxxxxxxx..",
    ".xxxxxxxxxx.",
]


def raggio(a):
    t = (a % (2 * math.pi)) / (2 * math.pi) * len(BORDO)
    i = int(t)
    return BORDO[i % 12] * (1 - t + i) + BORDO[(i + 1) % 12] * (t - i)


def intero():
    g = [["."] * L for _ in range(A)]
    # i due lacci di pergamena
    for y in range(20, A):
        for x in (8, 9, 10, 11, 18, 19, 20, 21):
            dx = (y - 20) // 5 * (-1 if x < 15 else 1)
            if not (y == A - 1 and x in (9, 10, 19, 20)):
                g[y][x + dx] = "n" if x in (8, 18) else "p"
    for y in range(A):
        for x in range(L):
            dx, dy = x - CX, y - CY
            d, r = math.hypot(dx, dy), raggio(math.atan2(dy, dx))
            if d > r:
                continue
            luce = -(dx + dy) / (d + 0.01)  # la luce viene dall'alto a sinistra
            k = "c"
            if d > r - 1.3:
                k = "l" if luce > 0.7 else "d" if luce < -0.3 else "c"
            elif 9.2 < d < 10.2:
                k = "d"
            elif 8.2 < d <= 9.2 and (x + y) % 2 == 0:
                k = "l"  # perline
            g[y][x] = k
    for y, riga in enumerate(SEGNO):
        for x, k in enumerate(riga):
            if k == "x":
                g[y + 8][x + 9] = "l"
                if g[y + 9][x + 10] == "c":
                    g[y + 9][x + 10] = "d"
    return g


def spezzato():
    g, r = intero(), [["."] * (L + 4) for _ in range(A)]
    crepa = lambda y: 15 + [0, 1, 2, 1, 0, -1, -2, -1][y % 8]
    for y in range(A):
        for x in range(L):
            k = g[y][x]
            if k == ".":
                continue
            c = crepa(y)
            if x < c - 1:
                r[y][x] = k
            elif x == c - 1:
                r[y][x] = "d" if k in "cdl" else k
            elif y + 2 < A and not (y < 7 and x > 19):  # la metà destra è scivolata giù e ha perso una scheggia
                r[y + 2][x + 3] = "d" if x == c and k in "cdl" else k
    for x, y in ((26, 3), (27, 3), (27, 4), (29, 6)):
        r[y][x] = "c"
    return r


for nome, g in (("intero", intero()), ("spezzato", spezzato())):
    print(f"    private static let {nome} = [")
    for riga in g:
        print(f'        "{"".join(riga)}",')
    print("    ]")
