# Mario Kart 64 für den Miyoo Mini Plus

*[English](README.md)*

Eine Portierung von [SpaghettiKart](https://github.com/HarbourMasters/SpaghettiKart), der PC-Fassung von Mario Kart 64, auf den Miyoo Mini Plus mit Onion OS. Der Handheld hat keinen Grafikchip. Deshalb zeichnet diese Fassung alles mit einem eigenen Software-Renderer, geschrieben für die NEON-Einheit des Miyoo. Er stammt aus dem Schwesterprojekt [Star Fox 64 für den Miyoo Mini Plus](https://github.com/raph-ael/StarshipMiyooMiniPlus).

> **Keine Spieldaten enthalten.** Du brauchst einen eigenen Dump deines Moduls von Mario Kart 64. Dieses Repository und die Releases enthalten weder ROM noch Grafik oder Musik des Spiels. Bitte frag nicht danach. Dies ist ein Fanprojekt ohne Verbindung zu Nintendo.

## Was du brauchst

- Miyoo Mini **Plus** (getestet mit Onion 4.3.1-1; der Miyoo Mini ohne Plus ist ungetestet)
- die Sammlung *Ports*, installiert über den Package Manager von Onion
- die **amerikanische** ROM als `.z64`, `.n64` oder `.v64`. SHA-1 in der Form `.z64`: `579c48e211ae952530ffc8738709f078d5dd215e`

Europäische und japanische ROMs gehen nicht, weil SpaghettiKart nur die amerikanische Fassung kennt. Dateien mit `.n64` und `.v64` enthalten dieselben Daten in anderer Byte-Reihenfolge. Ihre Prüfsummen weichen ab, umgewandelt werden sie automatisch.

## Installation

1. Lade `MarioKart64-MiyooMiniPlus-<Version>.zip` unter [Releases](https://github.com/raph-ael/SpaghettiKartMiyooMiniPlus/releases) herunter und entpacke es direkt auf die SD-Karte. Der Ordner `Roms` wird mit dem vorhandenen zusammengeführt.
2. Kopiere deine ROM nach `Roms/PORTS/Games/MarioKart64/`. Der Dateiname ist egal.
3. Öffne auf dem Miyoo *Ports* und starte *~Import ports*. Danach steht das Spiel unter *Platform*.
4. Starte es. Beim ersten Start entsteht aus deiner ROM die Datei `mk64.o2r`. **Auf dem Gerät des Autors dauerte das etwa 4 Minuten.** Lass das Gerät dabei an. Spätere Starts überspringen diesen Schritt.

Danach darfst du die ROM von der Karte löschen. Behalte `mk64.o2r`.

**Aktualisieren:** Entpacke das neue ZIP über das alte. Dein Spielstand ist nicht im ZIP und bleibt erhalten. Falls es in den Hinweisen zum Release steht, lösche `mk64.o2r` und lege die ROM wieder dazu, damit die Datei neu entsteht.

## Steuerung

| Miyoo | Aktion |
|---|---|
| Steuerkreuz | lenken |
| A | Gas |
| B | bremsen, rückwärts |
| R1 oder R2 | hüpfen, driften |
| L1 oder L2 | Item benutzen |
| X | Ansicht wechseln |
| Y | nach hinten sehen |
| Select | Karte, Tacho |
| Start | Pause |
| Menu (kurz) | beenden |

## Spielstand

Das Spiel speichert selbst in `default.sav` im Spielordner. Kopiere diese Datei, wenn du sie sichern möchtest.

## Tempo

Das Spiel läuft wie das Original mit 30 Bildern pro Sekunde. Auf dem Gerät gemessen, mit dem Computer am Steuer und ohne Tempobegrenzung: auf den meisten Rennstrecken im Schnitt 55 bis 70 Bilder pro Sekunde, an den aufwendigsten Stellen (DK's Jungle Parkway, Toad's Turnpike) 38 bis 50. Es bleibt also Luft; kurze Einbrüche, etwa beim Laden einer Strecke, sind möglich. Der Speicherbedarf liegt bei etwa 60 MB.

## Bekannte Grenzen

- Jede Strecke hat der Computer kurz gefahren, einen Cup länger. Nicht jeder Cup, jede Siegerehrung und jeder Geist ist geprüft.
- Die Modi für mehrere Spieler brauchen mehrere Controller und sind auf diesem Gerät nicht sinnvoll.
- Das eigene Intro von SpaghettiKart wird übersprungen, das Spiel beginnt mit dem originalen.
- Die Großbildschirme neben manchen Strecken bleiben schwarz.
- Das Einstellungsmenü, den Strecken-Editor und Mods von SpaghettiKart gibt es hier nicht oder sie sind ungetestet.

## Wenn etwas nicht geht

| Problem | Hilfe |
|---|---|
| Das Spiel fehlt in der Liste | *~Import ports* starten. Der Pfad muss `Roms/PORTS/Games/MarioKart64/spaghetti.o2r` lauten |
| „Keine ROM gefunden" | Die ROM muss entpackt sein (kein `.zip`) und neben `start.sh` liegen |
| „Diese ROM ist nicht verwendbar" | SHA-1 vergleichen. Nur die amerikanische Fassung geht. Einzelheiten stehen in `convert.log` |
| Der erste Start wurde unterbrochen | Einfach neu starten, eine halbfertige Datei wird nie benutzt |
| Das Spiel beendet sich | Ein [Issue](https://github.com/raph-ael/SpaghettiKartMiyooMiniPlus/issues) öffnen und `log.txt` anhängen. **Niemals ROM, `mk64.o2r` oder Spielstand anhängen** |

## Selbst bauen

Das steht in der [englischen README](README.md#building-it-yourself).

## Dank und Lizenzen

Grundlage sind SpaghettiKart (Commit `ce0f9358`), libultraship (`60c9bb71`) und Torch (`2d474ddb`). Danke an HarbourMasters, an die [Dekompilierung von Mario Kart 64](https://github.com/n64decomp/mk64), an alle in [SpaghettiKarts README](docs/SPAGHETTIKART.md) Genannten und an das Onion-Team.

SpaghettiKart nennt für den eigenen Code keine Lizenz. Die Lizenzen der übrigen Teile stehen in [THIRD_PARTY.md](THIRD_PARTY.md). Mario Kart ist eine Marke von Nintendo.
