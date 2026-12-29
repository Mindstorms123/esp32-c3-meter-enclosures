# Copy-Paste-Vorlage für MakerWorld

## Titel
**Snap-Fit ESP32-C3 Super Mini Enclosures – BK-G4 M Gas Meter & Hichi IR (SensoStar E)**

## Kurzbeschreibung (Summary)
Stützenfreie, klebefreie **Klick-Gehäuse** (inkl. parametrischer OpenSCAD-Dateien für den Parametric Model Maker) für **ESP32-C3 Super Mini**:
1. **Gaszähler `BK-G4 M`** (`NG-4701BM0443`) + `Meder MK04-1A71B` Reed-Sensor – Stufen-L-Form mit **5-Punkt-Klick-Deckel** & **45°-Tropfenloch** (M5)
2. **Hichi IR-Lesekopf TTL** (`Ø 27 mm`) als **Kombi-Gehäuse mit ESP32-C3** oder **Einzelkopf** – mit **6× `Ø 6 × 2 mm` Magneten** *(voll parametrisch: für jede Magnetgröße einfach `magnet_d` / `magnet_h` ändern!)* & optionaler **klickbarer `0,4 mm`-Schutz-Faceplate**
3. **ESP32-C3 Super Mini Einzelgehäuse** (z. B. Reserve / Wasserzähler)

> **Magnet-Tipp:** Wenn die Haltekraft durch die `0,4 mm`-Faceplate zu schwach ist, **Faceplate einfach weglassen**, alle 6 Magnete mit je 1 Tropfen Sekundenkleber (gleiche Polung!) bündig einkleben und optional dünnen Tesafilm als Kratzschutz drüberkleben. Für Einpressen ohne Kleber `magnet_spiel` auf `0.12`–`0.15` stellen.

Alle 3 ESP32-Gehäuse besitzen integrierte **Niederhalter** (USB-C + Ecken) und **Anschlag-Rippen**, damit die Platine komplett wackelfrei sitzt.

## Empfohlene Tags
`ESP32`, `ESP32-C3`, `Super Mini`, `Home Assistant`, `ESPHome`, `Gaszaehler`, `BK-G4`, `Hichi`, `IR Reader`, `Waermezaehler`, `SensoStar`, `Smart Home`, `Snap-Fit`, `Parametric`, `OpenSCAD`, `No Supports`

## Kategorie
Gadgets → Electronics / Smart Home

## Teileliste & Links (für Beschreibung)
- **Hichi IR-Lesekopf TTL (`Ø 27 mm`):** https://www.ebay.de/itm/314015558154
- **Meder `MK04-1A71B` Reed-Sensor (`23,0 × 13,9 × 5,9 mm`):** https://www.ebay.de/itm/147738659094 *(falls Link abläuft: nach `MK04-1A71B` suchen)*
- **ESP32-C3 Super Mini** (`22,8 × 18,0 mm` PCB)
- **Neodym-Magnete `Ø 6 × 2 mm`** (6× pro Kopf; andere Größe? Einfach `magnet_d` & `magnet_h` im Parametric Model Maker ändern!)
- **M5-Schraube** (~15–20 mm, selbstschneidend ins PETG-Tropfenloch)

## Druckprofil-Hinweis
- **PETG**, **`0,2 mm`** Schichthöhe, **Stützen AUS**
- Hichi-Köpfe vorzugsweise in **Schwarz / Dunkel** (weniger Streulicht auf den IR-Dioden)
- **Wichtiger Sicherheitshinweis:** Den weißen `MEDER M5`-Testmagneten aus dem Reed-Set niemals an den Gaszähler halten!

## Dateien hochladen
- `3mf/gas-zaehler-mit-esp32_klick.3mf` (1×)
- `3mf/Hichi_esp32_klick.3mf` (1×)
- `3mf/Hichi_klick.3mf` (2× für 3 Wärmezähler)
- `3mf/esp32-c3-supermini_klick.3mf` (optional)
- Für *Parametric Model Maker*: alle 4 Dateien aus `scad/`
