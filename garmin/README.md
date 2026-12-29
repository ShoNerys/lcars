# Garmin-Quellcode (Connect IQ, Monkey C)

Fertige Dateien und Installation: siehe [Haupt-README](../README.md).

| Uhr | Gerätekennung | Display |
|---|---|---|
| Fenix 7S | fenix7s | 240 x 240, 64 Farben |
| Fenix 7S Pro | fenix7spro | 240 x 240, 64 Farben |
| Fenix 8 AMOLED 43 mm | fenix843mm | 416 x 416 |
| Fenix 8 AMOLED 47 / 51 mm | fenix847mm | 454 x 454 |
| Fenix 8 Solar 47 mm | fenix8solar47mm | 260 x 260, 64 Farben |
| Fenix 8 Solar 51 mm | fenix8solar51mm | 280 x 280, 64 Farben |

- `source/LcarsView.mc`: Anzeige und Datenfelder. Koordinaten beziehen sich auf 454 x 454 und werden skaliert.
- `resources-round-*`: Hintergrund und Schriften je Auflösung.

Selbst bauen: mit dem Connect IQ SDK und VS Code (Erweiterung "Monkey C", Befehl "Build for Device")
oder über den GitHub-Ablauf "Garmin bauen". Dieser nutzt das inoffizielle Image `matco/connectiq-tester`.
