# Zifferblatt im LCARS-Stil für Garmin Fenix 8 und Fenix 7S (Connect IQ, Monkey C)

| Uhr | Gerätekennung |
|---|---|
| Fenix 7S | fenix7s |
| Fenix 7S Pro | fenix7spro |
| Fenix 8 AMOLED 43 mm | fenix843mm |
| Fenix 8 AMOLED 47 / 51 mm | fenix847mm |
| Fenix 8 Solar 47 mm | fenix8solar47mm |
| Fenix 8 Solar 51 mm | fenix8solar51mm |

## Bauen (PC)

1. Garmin Connect IQ SDK Manager installieren und anmelden: https://developer.garmin.com/connect-iq/sdk/
   Aktuelles SDK und unter "Devices" die eigene Uhr herunterladen.
2. Java (JDK) und Visual Studio Code installieren, dort die Erweiterung "Monkey C" von Garmin.
3. Diesen Ordner in VS Code öffnen. Strg+Umschalt+P: "Monkey C: Generate a Developer Key" (nur einmal).
4. Strg+Umschalt+P: "Monkey C: Build for Device", eigene Uhr und Zielordner wählen. Es entsteht eine .prg-Datei.

Wird eine Gerätekennung als unbekannt gemeldet: das Gerät im SDK Manager laden oder die Zeile aus manifest.xml entfernen.

## Installieren

1. Uhr per USB verbinden, Garmin Express schließen.
2. Die .prg nach GARMIN/Apps auf der Uhr kopieren und die Uhr trennen.
3. Das Zifferblatt auf der Uhr auswählen.

Schrift: Antonio, SIL Open Font License 1.1.
