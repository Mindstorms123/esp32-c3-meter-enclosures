# Gas- & Wärmezähler-Gehäuse für ESP32-C3 Super Mini (Klick-Verschluss, ohne Kleben)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25760590.svg)](https://doi.org/10.5281/zenodo.25760590)

Parametrische **3D-Druck-Gehäuse (OpenSCAD + fertige `.3mf`)** und **ESPHome-Konfigurationen** für:
- **Gaszähler `BK-G4 M`** (`NG-4701BM0443` / `DIN EN 1359:2007`, `1 imp ≙ 0,01 m³`) mit gekürztem **`Meder MK04-1A66B`** Reed-Sensor (`23,0 × 5,0 × 7,0 mm`, 2-Loch-Lasche abgetrennt)
- **Wärmezähler `Engelmann SensoStar E`** (bis zu 3×) mit **`Hichi IR-Lesekopf TTL`** (`Ø 28,2 mm` Platine, 2× Verdrehschutz bei `90°`/`270°`) + **6× `Ø 6 × 2 mm` Neodym-Magneten** (Press-Fit `6,05 mm` mit Einführ-Fase, *(frei anpassbar über `magnet_d` / `magnet_h` / `magnet_spiel`!)*), standardmäßig **ohne Abdeckung** für volle Magnetkraft *(optional aktivierbare `0,4 mm`-Faceplate)*
- **ESP32-C3 Super Mini** Einzelgehäuse (Reserve / z. B. für Wasserzähler)

> *English summary:* Support-free, glue-free, screwless parametric snap-fit enclosures (OpenSCAD + ready-to-print `.3mf`) for **BK-G4 M gas meters** (Standex-Meder `MK04-1A66B` reed sensor), **Engelmann SensoStar E heat meters** (Hichi TTL IR reader, `Ø 28.2 mm` PCB with dual anti-rotation pins + 6× press-fit `Ø 6 × 2 mm` magnets, chamfered pockets, faceplate disabled by default for maximum magnetic hold), and **ESP32-C3 Super Mini** boards with integrated hold-down ribs. Includes starter ESPHome YAML configs.

---

## Modelle (`scad/` & `3mf/`)

| Datei (`.3mf` / `.scad`) | Zweck | Besonderheiten |
|---|---|---|
| `3mf/gas-zaehler-mit-esp32_klick.3mf`<br>`scad/gaszaehler-bk-g4-c3-supermini.scad` | **Gaszähler BK-G4 M** + C3 Super Mini + `MK04-1A66B` (gekürzt) | Stufen-L-Form (`74,8 × 42,0 × 17,9 mm`) mit schmaler **`IN-Z61`-Zunge** (`9,6 mm`) für die `NG-4701BM0443`-Mulde, **5-Punkt-Klick-Deckel**, **45°-Tropfenloch** im `2,5 mm`-Schraub-Stutzen (mit `5 mm`-Anschlagkante), USB-C frei rechts, extra Platz für C3-Lötstellen (`auflage_h = 2,5 mm`, `24,0 × 19,2 mm`), Deckel-Niederhalter |
| `3mf/Hichi_esp32_klick.3mf`<br>`scad/hichi-kombi-c3-supermini.scad` | **WMZ 1 Kombi-Gehäuse** (Hichi IR + C3 Super Mini) | `53,4 × 32,8 × 12,4 mm`, `Ø 28,2 mm` Platine mit **2× Verdrehschutz (`90°`/`270°`)**, 6× `Ø 6 × 2 mm` Magnete (**`6,05 mm` Press-Fit** mit `0,4 mm` Einführ-Fase), ohne Abdeckung *(Faceplate optional über `mit_faceplate = true`)*, 4× Klick-Deckel, ESP32-Niederhalter, Schlitz für 2 weitere Hichi-Köpfe |
| `3mf/Hichi_klick.3mf`<br>`scad/hichi-lesekopf-5mm-magnete.scad` | **Hichi IR Einzelkopf** (z. B. WMZ 2 & 3) | `Ø 32,8 mm`, `Ø 28,2 mm` Platine mit **2× Verdrehschutz (`90°`/`270°`)**, 6× `Ø 6 × 2 mm` Magnete (**`6,05 mm` Press-Fit** mit `0,4 mm` Einführ-Fase), ohne Abdeckung *(Faceplate optional über `mit_faceplate = true`)*, 3× Klick-Deckel |
| `3mf/esp32-c3-supermini_klick.3mf`<br>`scad/esp32-c3-supermini-gehaeuse.scad` | **ESP32-C3 Super Mini Einzelbox** | `26,4 × 22,2 × 12,9 mm`, 3× Klick-Deckel, Montagelaschen, ESP32-Niederhalter, dünne Antennenwand (`1,2 mm`) |

*Alle `.scad`-Dateien sind **voll parametrisch** und funktionieren direkt im **MakerWorld Parametric Model Maker** oder in OpenSCAD Desktop – bei anderer Magnetgröße einfach `magnet_d`, `magnet_h` (und `magnet_spiel`) ändern, neu exportieren, fertig! Ebenso lassen sich z. B. `gesamthoehe`, `schraube_d` oder `kabel_b` direkt anpassen.*

---

## Teileliste / Bill of Materials

| Bauteil | Maße / Hinweis | Bezugsquelle (Beispiel) |
|---|---|---|
| **Hichi IR-Lesekopf TTL** | `Ø 28,2 mm` Platine (gemessen, 2× halbe Randlöcher bei `90°`/`270°`), `GND \| VCC \| RX \| TX`, `3,3 V` | [eBay-Artikel `314015558154`](https://www.ebay.de/itm/314015558154) |
| **Standex-Meder `MK04-1A66B`** Reed-Sensor *(ohne 2-Loch-Lasche)* | `23,0 × 5,0 × 7,0 mm` nach Abtrennen der Lasche, Schließer (Form A) – passt bündig in die `IN-Z61`-Mulde | [eBay-Artikel `147738659094`](https://www.ebay.de/itm/147738659094) *(ggf. nach `MK04-1A66B` suchen, falls Link abläuft)* |
| **ESP32-C3 Super Mini** | PCB `22,8 × 18,0 × 1,01 mm` (mit USB-C & Keramik-Antenne) | Handel / AliExpress / Amazon |
| **Neodym-Magnete `Ø 6 × 2 mm`** *(Standard in `.3mf`)* | 6× pro Hichi-Kopf (Taschen-Ø `6,05 mm` Press-Fit mit Einführ-Fase; **jede andere Größe einfach über `magnet_d` / `magnet_h` in OpenSCAD anpassen!**) | Handel / Baumarkt / Amazon |
| **M5-Schraube** (~15–20 mm) | Für den Gaszähler-Klemmarm (schneidet selbst ins PETG-Tropfenloch) | Baumarkt |

---

## Druckeinstellungen (getestet auf Bambu P1S)

- **Material:** **PETG** *(wichtig für die 45°-Klick-Federzungen und Temperatur-/Spannungsbeständigkeit)*
- **Farbe:** Vorzugsweise **dunkel / schwarz** bei den Hichi-IR-Köpfen (weniger Streulicht)
- **Schichthöhe:** **`0,2 mm`** *(optionales Faceplate = exakt 2 Schichten = `0,4 mm`)*
- **Stützen (Supports):** **AUS** (alle Teile liegen flach auf `Z = 0`, alle Rastnasen/Nuten & Tropfenloch sind 45°)

### Praxistipp zu den Magneten & Faceplate
- **Standard ist Press-Fit ohne Abdeckung (`mit_faceplate = false`):** Die Magnet-Taschen haben `magnet_spiel = 0.05` (`Ø 6,05 mm` + `0,4 mm` Einführ-Fase unten), sodass die Magnete fest sitzen und **maximale Haltekraft** ohne abschirmende Abdeckung liefern. Als Kratzschutz reicht ein Streifen dünner Tesafilm (`~0,05 mm`, praktisch kein Kraftverlust).
- **Je nach Drucker-Toleranz:** Falls die Magnete zu locker oder zu stramm sitzen, `magnet_spiel` leicht anpassen (z. B. `0.00`–`0.15`) oder 1 Mini-Tropfen Sekundenkleber verwenden.
- **Optionale Faceplate:** Falls gewünscht, in der `.scad`-Datei `mit_faceplate = true` setzen (reduziert allerdings die Magnetkraft leicht).
- **Andere Magnetgröße:** Einfach `magnet_d` (Durchmesser) und `magnet_h` (Dicke) oben in der `.scad`-Datei ändern und neu exportieren!

---

## Verdrahtung & Sicherheit

### Gaszähler (`esphome/gaszaehler.example.yaml`)
- `MK04-1A66B` (2-Loch-Lasche vorsichtig abtrennen, 1 mm Rand zum Balken lassen; Kabel auf ~8–10 cm kürzen) an **`GPIO4` + `GND`** (**Polung egal**). Blaue Onboard-LED (`GPIO8`) blinkt **2×** beim Schließen und **1×** beim Öffnen.
- ⚠️ **Den im Reed-Set beiliegenden weißen `MEDER M5`-Magneten nur auf dem Schreibtisch testen – niemals an den Gaszähler halten!**
- Vor dem Hinzufügen ins Home-Assistant-Energie-Dashboard erst den realen Zählerstand über **`Zählerstand setzen`** eintragen.

### Wärmezähler (`esphome/waermezaehler.example.yaml`)
- **WMZ 1:** `TX → GPIO4`, `RX → GPIO5`, `VCC → 3V3`, `GND → GND`
- **WMZ 2:** `TX → GPIO6`, `RX → GPIO7`, `VCC → 3V3`, `GND → GND`
- **WMZ 3:** `TX → GPIO0`, `RX → GPIO1`, `VCC → 3V3`, `GND → GND`
- ⚠️ **`VCC` zwingend an `3V3` (nicht `5V`!)**
- ⚠️ **Laut Hichi-Datenblatt: `TX → TX` und `RX → RX` (nicht kreuzen!)**
- Vorab prüfen, ob am SensoStar E **`radio on`** aktiv ist. Maximal 1× täglich abfragen, um die Zählerbatterie zu schonen.

---

## Lizenz / License

- **PolyForm Noncommercial License 1.0.0** (siehe [`LICENSE`](LICENSE)) – frei für private, nicht-kommerzielle Nutzung.
