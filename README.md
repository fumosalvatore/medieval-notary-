<p align="center"><img src="Foto/icona.png" width="128" alt="Icona di Medieval Notary"></p>

# Medieval Notary

**Non creare falsi storici.** Sei un notaio medievale: chi è in fila ti porta un documento e ti chiede di mettere una frase nella Cronaca. Leggi le fonti, confrontale e decidi se registrare, respingere o dire che le prove non bastano.

![Schermata iniziale](Foto/1-inizio.png)

| La mappa | Il banco del notaio |
| --- | --- |
| ![La mappa dei livelli](Foto/3-mappa.png) | ![Un documento e la Cronaca](Foto/4-banco.png) |

## I mondi

**L'Occidente latino:** La Donazione di Costantino, La papessa Giovanna, Le paure dell'anno Mille, I Vespri siciliani, Lo schiaffo di Anagni.

**Le terre dell'Islam:** La biblioteca di Alessandria, L'elefante del califfo, Saladino a Gerusalemme.

**La peste nera:** Le navi di Caffa, Il medico col becco, I pozzi avvelenati.

![La scelta del mondo](Foto/2-mondi.png)

Ogni mondo ha i suoi personaggi, la sua mappa e la sua musica.

I documenti sono reali, spesso riassunti, e le fonti sono elencate nei Credits. Il notaio, i visitatori e le loro richieste sono inventati.

## Come si gioca

- **Timbro:** registra, respingi o segna come non provata una frase.
- **Prove:** trova nei documenti i passi che la dimostrano.
- **Trascrizione:** ricomponi una parola coperta da una macchia.
- **Cronologia:** metti i fatti in ordine.

Nelle impostazioni si possono attivare il font accessibile e spegnere musica ed effetti sonori. Si gioca in orizzontale, su iPhone e iPad.

Il gioco è in italiano e in inglese: segue la lingua del dispositivo, e in ogni altra lingua usa l'inglese. Le traduzioni sono in `MedievalNotary/Localizable.xcstrings` (schermate) e `MedievalNotary/Livelli.xcstrings` (livelli); il controllo dei livelli verifica entrambe le lingue.

## Aprire il progetto

Servono Xcode e iOS 18 o successivo. Apri `MedievalNotary.xcodeproj` e avvia lo schema `MedievalNotary`. Per provarlo su un dispositivo scegli il tuo team in Signing & Capabilities.

Controllo dei livelli:

```bash
swiftc MedievalNotary/{Caso,Livelli,Islam,Peste,Traduzione}.swift Tests/main.swift -o /tmp/medieval-notary-test && /tmp/medieval-notary-test
```

Musica ed effetti sonori sono originali e si rigenerano con `python3 Strumenti/suoni.py`. I personaggi, i timbri e il libro sono disegnati da `python3 Strumenti/ritratti.py`.

## Crediti

Il font gotico è Jacquard 24, di The Soft Type Project Authors, con licenza [SIL Open Font License 1.1](MedievalNotary/Jacquard24-OFL.txt). Disegni, musica e suoni sono stati creati per questo gioco.
