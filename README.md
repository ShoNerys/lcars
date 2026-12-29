# Zifferblätter im LCARS-Stil

Private Fan-Zifferblätter für Amazfit- und Garmin-Uhren. Sie zeigen Uhrzeit, Wochentag, Datum, Akku, Schritte, Puls und Wetter.

| Amazfit GTR 3 | Garmin Fenix |
|---|---|
| ![Vorschau GTR 3](bilder/amazfit-gtr3.png) | ![Vorschau Fenix](bilder/garmin.png) |

Die Bilder sind Simulationen mit Beispielwerten.

## Download

| Uhr | Datei |
|---|---|
| Amazfit GTR 3 | [lcars.zpk](lcars.zpk), Installation per QR-Code |
| Garmin Fenix 7S | [LCARS-fenix7s.prg](downloads/LCARS-fenix7s.prg) |
| Garmin Fenix 7S Pro | [LCARS-fenix7spro.prg](downloads/LCARS-fenix7spro.prg) |
| Garmin Fenix 8 AMOLED, 43 mm | [LCARS-fenix843mm.prg](downloads/LCARS-fenix843mm.prg) |
| Garmin Fenix 8 AMOLED, 47 und 51 mm | [LCARS-fenix847mm.prg](downloads/LCARS-fenix847mm.prg) |
| Garmin Fenix 8 Solar, 47 mm | [LCARS-fenix8solar47mm.prg](downloads/LCARS-fenix8solar47mm.prg) |
| Garmin Fenix 8 Solar, 51 mm | [LCARS-fenix8solar51mm.prg](downloads/LCARS-fenix8solar51mm.prg) |

Zum Herunterladen die Datei öffnen und auf das Download-Symbol klicken.

## Installation: Garmin

1. Garmin Express schließen und die Uhr per USB an den PC anschließen.
2. Die passende `.prg` in den Ordner `GARMIN/APPS` der Uhr kopieren.
3. Uhr abstecken und in der Zifferblatt-Auswahl „LCARS-Stil“ wählen.

## Installation: Amazfit GTR 3

1. In der Zepp-App unter Profile > Settings > About siebenmal auf das Zepp-Logo tippen.
2. Profile > Amazfit GTR 3 > Developer Mode > Scan öffnen.
3. Diesen QR-Code von einem zweiten Bildschirm scannen. Die Kamera-App funktioniert dafür nicht.

<img src="bilder/qr-amazfit-gtr3.png" alt="QR-Code für die Zepp-App" width="300">

## Ordner

| Pfad | Inhalt |
|---|---|
| `downloads/` | fertige Garmin-Dateien, werden automatisch gebaut |
| `garmin/` | Quellcode für Fenix 7S und Fenix 8 (Monkey C) |
| `amazfit-gtr3/` | Quellcode für die GTR 3 (Zepp OS 1.0) |
| `bilder/` | Vorschaubilder und QR-Code |
| `lcars.zpk`, `index.html` | Paket und Installationsseite für die GTR 3. Nicht verschieben, der QR-Code verweist auf `lcars.zpk`. |

Jede Änderung in `garmin/` baut die Garmin-Dateien neu. Das GTR-3-Paket wird mit `zeus build` von Hand gebaut.

## Stand

Mit den Werkzeugen der Hersteller gebaut. Fenix 7S, Fenix 8 AMOLED 47/51 mm und Fenix 8 Solar 47 mm liefen in Garmins Simulator. Auf echten Uhren noch nicht bestätigt.

## Hinweise

Kein offizielles Produkt und nicht mit Garmin, Zepp Health oder den Rechteinhabern von Star Trek verbunden.
Schrift: Antonio, SIL Open Font License 1.1, Lizenztext in den Quellcode-Ordnern.
