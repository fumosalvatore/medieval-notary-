<p align="center"><img src="Foto/icona.png" width="128" alt="Icona di Medieval Notary"></p>

# Medieval Notary

**Non creare falsi storici.** Sei un notaio medievale: chi è in fila ti porta un documento e ti chiede di mettere una frase nella Cronaca. Leggi le fonti, confrontale e decidi se registrare, respingere o dire che le prove non bastano.

![Schermata iniziale](Foto/1-inizio.png)

| La mappa | Il banco del notaio |
| --- | --- |
| ![La mappa dei livelli](Foto/2-mappa.png) | ![Un documento e la Cronaca](Foto/3-banco.png) |

## I livelli

1. La Donazione di Costantino
2. La papessa Giovanna
3. Le paure dell'anno Mille
4. I Vespri siciliani
5. Lo schiaffo di Anagni

I documenti sono reali, spesso riassunti, e le fonti sono elencate nei Credits. Il notaio, i visitatori e le loro richieste sono inventati.

## Come si gioca

- **Timbro:** registra, respingi o segna come non provata una frase.
- **Prove:** trova nei documenti i passi che la dimostrano.
- **Trascrizione:** ricomponi una parola coperta da una macchia.
- **Cronologia:** metti i fatti in ordine.

Nelle impostazioni si possono attivare il font accessibile e spegnere musica ed effetti sonori. Si gioca in orizzontale, su iPhone e iPad.

## Aprire il progetto

Servono Xcode e iOS 18 o successivo. Apri `Giocolucia.xcodeproj` (il nome originale del progetto) e avvia lo schema `Giocolucia`. Per provarlo su un dispositivo scegli il tuo team in Signing & Capabilities.

Controllo dei livelli:

```bash
swiftc Giocolucia/Caso.swift Giocolucia/Livelli.swift Tests/main.swift -o /tmp/giocolucia-test && /tmp/giocolucia-test
```

Musica ed effetti sonori sono originali e si rigenerano con `python3 Strumenti/suoni.py`.

## Crediti

Il font gotico è Jacquard 24, di The Soft Type Project Authors, con licenza [SIL Open Font License 1.1](Giocolucia/Jacquard24-OFL.txt). Disegni, musica e suoni sono stati creati per questo gioco.
