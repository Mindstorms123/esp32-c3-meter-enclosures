// Parametrisches 3D-Modell: Hichi IR-Lesekopf TTL (Ø 27 mm)
// mit kleinen Einzelmagneten (6× Ø 5 mm Neodym)
// Optional mit kompaktem Fach für ESP32-C3 Super Mini.
//
// Nutzung:
//   - In OpenSCAD (oder MakerWorld Parametric Model Maker / Web-OpenSCAD) öffnen.
//   - Zuerst "magnet_h" (Dicke deiner 5-mm-Magnete!) prüfen/anpassen.
//   - Dann "teil" auf "beide_nebeneinander" (für schnellen Druck auf 1 Platte)
//     bzw. einzeln auf "unterteil" / "deckel" stellen, rendern (F6) und als STL exportieren.
//   - Empfehlung: PETG, 0,2 mm Schichthöhe, keine Stützen nötig!

/* [Ausgabe] */
// Welches Teil soll erzeugt werden?
teil = "beide_nebeneinander"; // [unterteil, deckel, faceplate, c3_fach, beide_nebeneinander, alle]
// Klick-Faceplate über den 6 Magneten (schützt Wärmezähler & hält Magnete ohne Kleben!)
mit_faceplate = false;
faceplate_h = 0.4;       // 2 saubere PETG-Schichten (0,2 mm) -> volle Magnetkraft, top Schutz!
// Bei true: Deckel erhält ein Kabel-Loch in der Mitte + separates C3-Fach (ohne Stützen druckbar)
mit_c3_supermini = false;

/* [Magnete (6 Stück pro Kopf, 18 Stück = 3 Köpfe)] */
magnet_anzahl = 6;       // Anzahl Einzelmagnete im Kranz
magnet_d = 6.0;          // Durchmesser deiner Magnete in mm (Foto-Messung: ~5,9–6,0 mm!)
magnet_h = 2.0;          // WICHTIG: Dicke kurz nachmessen! (typisch 2.0 oder 3.0 mm)
magnet_spiel = 0.05;     // Leichte Presspassung (+0.05 mm -> 6,05 mm: Magnete lassen sich leicht reindrücken & sitzen fest!)
magnet_recess = 0.0;     // 0.0 = bündig; 0.2 = leicht versenkt (schützt Zählerglas)
// Magnete unter dem Platinenrand (kompakt Ø ~32 mm) oder im Außenflansch (Ø ~44 mm)?
magnete_aussen_flansch = false;

/* [Hichi IR-Platine] */
pcb_d = 28.2;            // Foto-Messung: tatsächlicher Platinen-Ø ist ~28,2 mm (vorher 27,0 war zu eng!)
pcb_spiel = 0.6;         // Spiel für entspanntes Einlegen (Innenraum 28,8 mm)
pcb_kerbe_winkel = [90, 270]; // Halbe Rand-Löcher links/rechts (Verdrehsicherung!)
pcb_kerbe_d = 2.8;       // Passnase Ø 2,8 mm für die ~3,4-mm-Halblöcher der Platine
pcb_kerbe_tiefe = 1.2;   // Überstand in die Platinen-Kammer
pcb_kerbe_h = 3.2;       // Höhe über Platinen-Boden (endet weit unter der Deckel-Lippe!)
pcb_raum_h = 6.5;        // Innenhöhe für Platine + Lötstellen/Kabelabgang
ir_fenster_d = 14.0;     // Zentrales Fenster für die 2 IR-Dioden
trennwand_h = 0.6;       // Isolierschicht zwischen Magneten und Platinen-Unterseite

/* [Gehäuse & Kabel] */
wand = 2.0;              // Außenwandstärke
deckel_h = 2.0;          // Stärke des Deckels
lippe_h = 2.2;           // Einstecktiefe der Führungs-Lippe
lippe_spiel = 0.20;      // Spiel zwischen Deckel-Lippe und Innenwand
kabel_b = 5.5;           // Breite des Kabelschlitzes (für 4 dünne TTL-Adern)
kabel_h = 3.8;           // Höhe des Kabelschlitzes

/* [Klick-Verschluss (stützenfrei, ohne Kleben)] */
klick_verschluss = true; // true = Schnapp-Rastung (3× gebogene Federzunge) | false = glatte Press-Lippe
press_lippe_spiel = 0.08;// Nur bei klick_verschluss = false (stramme Presspassung)
rast_winkel_liste = [90, 180, 270]; // Positionen der 3 Rastnasen (fern vom Kabelschlitz bei 0°)
rast_bogen = 22;         // Breite jeder Rastnase in Grad (~5,3 mm bei Ø 27,6 mm)
rast_schlitz_winkel = 4.2; // Breite der Federschlitze in Grad (~1,0 mm)
rast_z = 2.65;           // Abstand von der Deckel-Innenseite zur Mitte der Rastnase
rast_tiefe = 0.45;       // Tiefe der Rastnut im Unterteil (lässt 1,55 mm Restwand)
rast_nut_mitte = 0.80;   // Gerade Mittelhöhe der Rastnut
rast_nase = 0.52;        // Überstand der Rastnase über die Lippe (0,32 mm Einrastweg)
rast_nase_mitte = 0.50;  // Gerade Mittelhöhe der Rastnase
rast_wand = 1.0;         // Dicke der Federzunge (2 saubere PETG-Wände)
rast_zunge_h = 3.70;     // Gesamthöhe der Federzunge (lässt ~1,2 mm Luft über Platinenrand)

/* [ESP32-C3 Super Mini Fach (exakt nach esp32-c3-supermini.step)] */
// Original-PCB: 22.80 × 18.00 × 1.01 mm | USB-C: 8.94 mm breit, 4.16 mm hoch, -1.40 mm Überstand, Mitte bei y = 8.75 mm
c3_l = 23.4;             // Länge Innenraum (22.80 mm PCB + 0.6 mm Spiel)
c3_b = 18.6;             // Breite Innenraum (18.00 mm PCB + 0.6 mm Spiel)
c3_h = 9.5;              // Innenhöhe (genug Luft für Lötstellen + 4.16 mm USB-C + Kabel)
usb_b = 10.8;            // USB-C Ausschnitt Breite (8.94 mm Buchse + Luft für Stecker)
usb_h = 5.2;             // USB-C Ausschnitt Höhe (4.16 mm + Luft)
usb_offset_y = -0.25;    // Buchse sitzt 0.25 mm außermittig (y=8.75 statt 9.00 mm)

/* [Qualität] */
$fn = 96;
eps = 0.05;

// Abgeleitete Maße
pcb_raum_d = pcb_d + pcb_spiel;
boden_h = magnet_h + magnet_recess + trennwand_h;
unterteil_h = boden_h + pcb_raum_h;
magnet_tasche_d = magnet_d + magnet_spiel;
magnet_tasche_h = magnet_h + magnet_recess;

// Ringradius für die 6 Magnete
magnet_ring_r = magnete_aussen_flansch
    ? (pcb_raum_d / 2 + 1.2 + magnet_tasche_d / 2)
    : (ir_fenster_d / 2 + 1.0 + magnet_tasche_d / 2);

aussen_d = magnete_aussen_flansch
    ? ((magnet_ring_r + magnet_tasche_d / 2 + 1.6) * 2)
    : (pcb_raum_d + 2 * wand);

// Kurze Sicherheitsprüfung in der OpenSCAD-Konsole
echo(str("Außendurchmesser: ", aussen_d, " mm | Gesamthöhe Unterteil: ", unterteil_h, " mm"));
echo(str("Magnet-Ringradius: ", magnet_ring_r, " mm | Taschen-Ø: ", magnet_tasche_d, " mm | Tiefe: ", magnet_tasche_h, " mm"));
if (!magnete_aussen_flansch && (magnet_ring_r + magnet_tasche_d / 2) > (aussen_d / 2 - 1.0)) {
    echo("WARNUNG: Magnete sitzen sehr nah am Außenrand – ggf. magnete_aussen_flansch = true setzen!");
}

module magnet_taschen() {
    for (i = [0 : magnet_anzahl - 1]) {
        angle = i * 360 / magnet_anzahl;
        rotate([0, 0, angle])
            translate([magnet_ring_r, 0, -eps]) {
                cylinder(d = magnet_tasche_d, h = magnet_tasche_h + eps);
                // Kleine Einführ-Fase unten für leichtes, gerades Reindrücken
                cylinder(d1 = magnet_tasche_d + 0.5, d2 = magnet_tasche_d, h = 0.4 + eps);
            }
    }
}

// 2× halbrunde Passnasen (greifen in die halben Löcher am Rand der Hichi-Platine -> verdrehsicher!)
module pcb_verdrehschutz(z_start) {
    for (ang = pcb_kerbe_winkel) {
        rotate([0, 0, ang])
            translate([pcb_raum_d / 2 - pcb_kerbe_tiefe + pcb_kerbe_d / 2, 0, z_start - eps])
                cylinder(d = pcb_kerbe_d, h = pcb_kerbe_h + eps);
    }
}

// Gebogene Rastnut (45°-Schrägen, 100% stützenfrei) in der runden Innenwand
module rast_nut_bogen(r_innen, wink) {
    rotate([0, 0, -wink / 2])
        rotate_extrude(angle = wink, convexity = 4)
            polygon([
                [r_innen - eps,        -rast_z + rast_nut_mitte / 2 + rast_tiefe],
                [r_innen + rast_tiefe, -rast_z + rast_nut_mitte / 2],
                [r_innen + rast_tiefe, -rast_z - rast_nut_mitte / 2],
                [r_innen - eps,        -rast_z - rast_nut_mitte / 2 - rast_tiefe]
            ]);
}

// Gebogene Federzunge mit 45°-Rastnase (druckt flach ohne Stützen)
module rast_nase_bogen(r_innen, wink) {
    r_lip = r_innen - lippe_spiel;
    rotate([0, 0, -wink / 2])
        rotate_extrude(angle = wink, convexity = 4)
            polygon([
                [r_lip - rast_wand, -eps],
                [r_lip,             -eps],
                [r_lip,             rast_z - rast_nase_mitte / 2 - rast_nase],
                [r_lip + rast_nase, rast_z - rast_nase_mitte / 2],
                [r_lip + rast_nase, rast_z + rast_nase_mitte / 2],
                [r_lip,             rast_z + rast_nase_mitte / 2 + rast_nase],
                [r_lip,             rast_zunge_h - 0.30],
                [r_lip - 0.30,      rast_zunge_h],
                [r_lip - rast_wand, rast_zunge_h]
            ]);
}

// Faceplate-Klick-Geometrie (rastet im Ø 14 mm IR-Fenster zwischen den Magneten bei 30°/150°/270° ein!)
fp_winkel_liste = [30, 150, 270];
fp_bogen = 24;
fp_spiel = 0.15;
fp_z = 1.50;             // Mitte Rastnut/-nase über Unterkante (über 0,6-mm-Fase & unter 2,6-mm-Platine!)
fp_tiefe = 0.35;         // Nuttiefe (lässt >= 2,7 mm Vollmaterial bis zum nächsten Magneten!)
fp_nut_mitte = 0.50;
fp_nase = 0.40;          // 0,25 mm Einrastweg bei 0,15 mm Spiel
fp_nase_mitte = 0.25;
fp_wand = 0.90;
fp_zunge_h = 2.15;       // endet 0,45 mm unterhalb der Hichi-Platine (2,60 mm)!

module fp_nut_bogen(r_innen, wink) {
    rotate([0, 0, -wink / 2])
        rotate_extrude(angle = wink, convexity = 4)
            polygon([
                [r_innen - eps,      fp_z + fp_nut_mitte / 2 + fp_tiefe],
                [r_innen + fp_tiefe, fp_z + fp_nut_mitte / 2],
                [r_innen + fp_tiefe, fp_z - fp_nut_mitte / 2],
                [r_innen - eps,      fp_z - fp_nut_mitte / 2 - fp_tiefe]
            ]);
}

module fp_nase_bogen(r_innen, wink) {
    r_lip = r_innen - fp_spiel;
    rotate([0, 0, -wink / 2])
        rotate_extrude(angle = wink, convexity = 4)
            polygon([
                [r_lip - fp_wand, -eps],
                [r_lip,           -eps],
                [r_lip,           fp_z - fp_nase_mitte / 2 - fp_nase],
                [r_lip + fp_nase, fp_z - fp_nase_mitte / 2],
                [r_lip + fp_nase, fp_z + fp_nase_mitte / 2],
                [r_lip,           fp_z + fp_nase_mitte / 2 + fp_nase],
                [r_lip,           fp_zunge_h - 0.25],
                [r_lip - 0.25,    fp_zunge_h],
                [r_lip - fp_wand, fp_zunge_h]
            ]);
}

// Klickbare Schutz-Faceplate über den 6 Magneten (Ø 14 mm IR-Fenster bleibt frei, druckt flach ohne Stützen!)
module faceplate() {
    difference() {
        union() {
            // Dünner Schutzring (0,4 mm = 2 Schichten PETG)
            cylinder(d = aussen_d - 0.2, h = faceplate_h);

            // 3× kleine Rastnasen (greifen zwischen den Magneten ins IR-Fenster)
            for (ang = fp_winkel_liste) {
                rotate([0, 0, ang])
                    translate([0, 0, faceplate_h])
                        fp_nase_bogen(ir_fenster_d / 2, fp_bogen);
            }
        }

        // Zentrales IR-Fenster bleibt komplett frei (bündig mit Innenseite der Rastnasen -> 0 Überhang!)
        translate([0, 0, -eps])
            cylinder(d = (ir_fenster_d / 2 - fp_spiel - fp_wand) * 2, h = faceplate_h + 2 * eps);
    }
}

module unterteil() {
    difference() {
        union() {
            // Hauptkörper
            cylinder(d = aussen_d, h = unterteil_h);
        }

        // Zentrales IR-Fenster (durchgehend von unten bis in den Platinenraum)
        translate([0, 0, -eps])
            cylinder(d = ir_fenster_d, h = boden_h + 2 * eps);

        // Taschen für die Einzelmagnete (von unten einpressbar)
        magnet_taschen();

        // Innenraum für die runde 27-mm-Hichi-Platine
        translate([0, 0, boden_h])
            cylinder(d = pcb_raum_d, h = pcb_raum_h + eps);

        // Seitlicher Kabelschlitz (oben offen, leicht nach unten reichend)
        translate([0, -kabel_b / 2, unterteil_h - kabel_h])
            cube([aussen_d / 2 + 2, kabel_b, kabel_h + eps]);

        // Kleine Fase / Greifkante unten am IR-Fenster für besseres Zentrieren
        translate([0, 0, -eps])
            cylinder(d1 = ir_fenster_d + 0.8, d2 = ir_fenster_d, h = 0.6);

        // 3× Rastnuten für Klick-Verschluss
        if (klick_verschluss) {
            for (ang = rast_winkel_liste) {
                rotate([0, 0, ang])
                    translate([0, 0, unterteil_h])
                        rast_nut_bogen(pcb_raum_d / 2, rast_bogen + 2);
            }
        }

        // 3× kleine Rastnuten für die Magnet-Faceplate im Ø 14 mm IR-Fenster (30°/150°/270°)
        if (mit_faceplate) {
            for (ang = fp_winkel_liste) {
                rotate([0, 0, ang])
                    fp_nut_bogen(ir_fenster_d / 2, fp_bogen + 4);
            }
        }
    }

    // 2× Verdrehschutz-Nasen für die halben Rand-Löcher der Hichi-Platine (90° & 270°)
    intersection() {
        translate([0, 0, boden_h - eps])
            cylinder(d = pcb_raum_d + 0.4, h = pcb_kerbe_h + 0.2);
        pcb_verdrehschutz(boden_h);
    }
}

module c3_fach() {
    // Separates Aufsatz-Fach für ESP32-C3 Super Mini (druckt flach ohne Stützen,
    // wird mittig auf die flache Außenseite des Deckels geklebt)
    box_l = c3_l + 2 * wand;
    box_b = c3_b + 2 * wand;
    boden = 1.6;
    box_h = boden + c3_h;

    translate([-box_l / 2, -box_b / 2, 0]) {
        difference() {
            cube([box_l, box_b, box_h]);

            // Innenraum für ESP32-C3 Super Mini (oben offen)
            translate([wand, wand, boden])
                cube([c3_l, c3_b, c3_h + eps]);

            // USB-C-Ausschnitt an einer Stirnseite (exakt nach STEP: z=0.10..4.16, y-Versatz -0.25 mm)
            translate([-eps, (box_b - usb_b) / 2 + usb_offset_y, boden + 0.4])
                cube([wand + 2 * eps, usb_b, usb_h]);

            // Kabeldurchführung nach unten zum Hichi-Lesekopf
            translate([box_l / 2, box_b / 2, -eps])
                cylinder(d = 6.5, h = boden + 2 * eps);
        }
    }
}

module deckel() {
    eff_spiel = klick_verschluss ? lippe_spiel : press_lippe_spiel;
    lippe_aussen_d = pcb_raum_d - 2 * eff_spiel;
    lippe_innen_d = max(ir_fenster_d, lippe_aussen_d - 2 * 1.4);

    difference() {
        union() {
            // Deckelscheibe (schließt bündig mit dem Gehäuse ab)
            cylinder(d = aussen_d, h = deckel_h);

            // Einsteck-Lippe (mit Lücke am Kabelschlitz & Federschlitzen für Rastnasen)
            translate([0, 0, deckel_h - eps])
                difference() {
                    cylinder(d = lippe_aussen_d, h = lippe_h + eps);
                    translate([0, 0, -eps])
                        cylinder(d = lippe_innen_d, h = lippe_h + 3 * eps);
                    // Aussparung für den Kabelschlitz
                    translate([0, -(kabel_b + 1.0) / 2, -eps])
                        cube([aussen_d / 2 + 2, kabel_b + 1.0, lippe_h + 3 * eps]);
                    // Freischnitte in der Führungs-Lippe für die 3 Federzungen
                    if (klick_verschluss) {
                        for (ang = rast_winkel_liste) {
                            freiwinkel = rast_bogen + 2 * rast_schlitz_winkel;
                            rotate([0, 0, ang - freiwinkel / 2])
                                translate([0, 0, eps])
                                    rotate_extrude(angle = freiwinkel, convexity = 4)
                                        translate([lippe_innen_d / 2 - 0.5, 0])
                                            square([lippe_aussen_d / 2 - lippe_innen_d / 2 + 1.5, lippe_h + 2]);
                        }
                    }
                }

            // 3× Federzungen mit Rastnasen
            if (klick_verschluss) {
                for (ang = rast_winkel_liste) {
                    rotate([0, 0, ang])
                        translate([0, 0, deckel_h])
                            rast_nase_bogen(pcb_raum_d / 2, rast_bogen);
                }
            }
        }

        // Kleine Öffnungs-Kerbe außen bei 180° (für Fingernagel / kleinen Schlitzschraubendreher)
        if (klick_verschluss) {
            translate([-aussen_d / 2 - eps, -2.2, deckel_h - 0.8])
                cube([0.85, 4.4, 0.8 + eps]);
        }

        // Kabeldurchführung nach oben ins C3-Fach (nur bei Kombi-Version)
        if (mit_c3_supermini) {
            translate([0, 0, -eps])
                cylinder(d = 6.5, h = deckel_h + 2 * eps);
        }
    }
}

if (teil == "unterteil") {
    unterteil();
} else if (teil == "deckel") {
    deckel();
} else if (teil == "faceplate") {
    faceplate();
} else if (teil == "c3_fach") {
    c3_fach();
} else if (teil == "alle") {
    translate([-(aussen_d + 4), 0, 0]) unterteil();
    deckel();
    translate([aussen_d + 4, 0, 0]) c3_fach();
    if (mit_faceplate) translate([0, -(aussen_d + 4), 0]) faceplate();
} else {
    translate([-(aussen_d / 2 + 3), 0, 0]) unterteil();
    translate([ (aussen_d / 2 + 3), 0, 0]) deckel();
    if (mit_faceplate) translate([0, -(aussen_d + 4), 0]) faceplate();
}
