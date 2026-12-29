// Passgenaues Gehäuse für ESP32-C3 Super Mini
// Exakt abgeleitet aus: esp32-c3-supermini.step
//   - PCB:             22.80 × 18.00 × 1.01 mm
//   - USB-C-Buchse:     8.94 mm breit, 4.16 mm hoch (z = 0.10..4.16 mm),
//                       steht 1.40 mm über die Stirnseite über, Mitte bei y = 8.75 mm
//   - Keramik-Antenne:  2.00 × 4.92 × 0.97 mm bei x = 20.73..22.73 mm (gegenüber USB-C)
//
// Nutzung:
//   - In MakerWorld Parametric Model Maker (https://makerworld.com/en/makerlab/parametricModelMaker)
//     oder OpenSCAD laden, Generate / F6 -> STL/3MF exportieren -> in Bambu Studio drucken.
//   - Empfehlung: PETG, 0.2 mm Schichthöhe, keine Stützen nötig!

/* [Ausgabe] */
teil = "beide_nebeneinander"; // [unterteil, deckel, beide_nebeneinander]
// Kabelschlitz-Breite: z.B. 5.5 mm (Gaszähler: 2 Adern) oder 9.5 mm (Wärmezähler: 3x Hichi-Strang)
kabel_b = 6.0;
// Seitliche Befestigungslaschen (für Powerstrip oder kleine Schrauben)?
montagelaschen = true;

/* [Platinen- & Gehäusemaße (aus STEP)] */
pcb_l = 22.8;
pcb_b = 18.0;
spiel = 0.6;                 // Innenraum: 23.4 × 18.6 mm
innen_h = 9.5;               // 1.5 mm Luft unter PCB + 1.01 mm PCB + Kabel/USB-Luft
auflage_h = 1.5;             // seitliche Auflage-Leisten (lassen Mitte für Lötstellen frei)
auflage_b = 1.6;
wand = 1.8;
antenne_wand = 1.2;          // dünnere Wand vor der Keramik-Antenne (besseres WLAN)
boden = 1.6;
deckel_h = 1.8;
lippe_h = 2.0;
lippe_spiel = 0.20;

/* [Klick-Verschluss (stützenfrei, ohne Kleben)] */
klick_verschluss = true; // true = Schnapp-Rastung (3× Federzunge) | false = glatte Press-Lippe
press_lippe_spiel = 0.08;// Nur bei klick_verschluss = false (stramme Presspassung)
rast_z = 2.65;           // Abstand von der Deckel-Innenseite zur Mitte der Rastnase
rast_tiefe = 0.45;       // Tiefe der Rastnut im Unterteil (lässt 1,35 mm Restwand)
rast_nut_mitte = 0.80;   // Gerade Mittelhöhe der Rastnut
rast_nase = 0.52;        // Überstand der Rastnase über die Lippe (0,32 mm Einrastweg)
rast_nase_mitte = 0.50;  // Gerade Mittelhöhe der Rastnase
rast_wand = 1.0;         // Dicke der Federzunge (2 saubere PETG-Wände)
rast_zunge_h = 3.70;     // Gesamthöhe der Federzunge (~3,3 mm Luft über Platinenrand)
rast_schlitz = 1.0;      // Breite der Federschlitze in der Führungs-Lippe

/* [USB-C-Ausschnitt (aus STEP)] */
usb_b = 11.2;                // 8.94 mm Buchse + Platz für Steckerkragen (abgerundet)
usb_h = 4.8;                 // 4.16 mm Gesamthöhe + Platz (Radius = 2.4 mm)
usb_offset_y = -0.25;        // Mitte bei y = 8.75 mm statt 9.00 mm

/* [Qualität] */
$fn = 64;
eps = 0.05;

// Abgeleitete Maße
in_l = pcb_l + spiel;
in_b = pcb_b + spiel;
box_l = wand + in_l + antenne_wand;
box_b = in_b + 2 * wand;
box_h = boden + innen_h;

echo(str("Außenmaße Box: ", box_l, " × ", box_b, " × ", box_h + deckel_h, " mm"));

module laschen() {
    lasche_l = 10.0;
    lasche_b = 6.5;
    for (sy = [-1, 1]) {
        y_pos = (sy < 0) ? -lasche_b : box_b - eps;
        translate([(box_l - lasche_l) / 2, y_pos, 0])
            difference() {
                cube([lasche_l, lasche_b + eps, 2.2]);
                translate([lasche_l / 2, (sy < 0 ? lasche_b / 2 : lasche_b / 2 + eps), -eps])
                    cylinder(d = 3.4, h = 2.2 + 2 * eps); // M3-Loch
            }
    }
}

// Gerade Rastnut: Innenwand bei lokal y=0, Vollmaterial in +Y, Oberkante bei z=0
module rast_nut_gerade(b) {
    rotate([0, -90, 0])
        linear_extrude(height = b, center = true)
            polygon([
                [-rast_z + rast_nut_mitte / 2 + rast_tiefe, -eps],
                [-rast_z + rast_nut_mitte / 2,              rast_tiefe],
                [-rast_z - rast_nut_mitte / 2,              rast_tiefe],
                [-rast_z - rast_nut_mitte / 2 - rast_tiefe, -eps]
            ]);
}

// Gerade Federzunge mit Rastnase: Innenwand-Referenz bei lokal y=0, +Z nach oben ins Gehäuse
module rast_nase_gerade(b) {
    y_lip = -lippe_spiel;
    rotate([0, -90, 0])
        linear_extrude(height = b, center = true)
            polygon([
                [-eps,                                      y_lip - rast_wand],
                [-eps,                                      y_lip],
                [rast_z - rast_nase_mitte / 2 - rast_nase,  y_lip],
                [rast_z - rast_nase_mitte / 2,              y_lip + rast_nase],
                [rast_z + rast_nase_mitte / 2,              y_lip + rast_nase],
                [rast_z + rast_nase_mitte / 2 + rast_nase,  y_lip],
                [rast_zunge_h - 0.30,                       y_lip],
                [rast_zunge_h,                              y_lip - 0.30],
                [rast_zunge_h,                              y_lip - rast_wand]
            ]);
}

// Dynamische Position der oberen (+Y) Rastzunge, immer klar rechts vom Kabelschlitz
rast_rechts_x = max(18.6, wand + 2.0 + kabel_b + 1.0 + rast_schlitz + 2.8);
rast_punkte = [
    [8.0,           wand,        5.6, 180],
    [18.6,          wand,        5.6, 180],
    [rast_rechts_x, wand + in_b, 5.6,   0]
];

module unterteil() {
    difference() {
        union() {
            cube([box_l, box_b, box_h]);
            if (montagelaschen) laschen();
        }

        // Innenraum
        translate([wand, wand, boden])
            cube([in_l, in_b, innen_h + eps]);

        // Abgerundeter USB-C-Ausschnitt (Stadium-Form) an der Stirnseite (x = 0)
        // PCB liegt auf auflage_h über dem Boden; Buchsen-Unterkante bei +0.10 mm
        translate([-eps, box_b / 2 + usb_offset_y, boden + auflage_h - 0.1 + usb_h / 2])
            rotate([0, 90, 0])
                hull() {
                    translate([0, -(usb_b - usb_h) / 2, 0]) cylinder(d = usb_h, h = wand + 2 * eps);
                    translate([0,  (usb_b - usb_h) / 2, 0]) cylinder(d = usb_h, h = wand + 2 * eps);
                }

        // Kabelschlitz seitlich (nahe der USB-Seite, damit Antennen-Ende frei bleibt!)
        translate([wand + 2.0, box_b - wand - eps, box_h - 4.5])
            cube([kabel_b, wand + 2 * eps, 4.5 + eps]);

        // 3× Rastnuten für Klick-Verschluss (fern von USB-C, Antennenwand & Kabelschlitz)
        if (klick_verschluss) {
            for (p = rast_punkte) {
                translate([p[0], p[1], box_h])
                    rotate([0, 0, p[3]])
                        rast_nut_gerade(p[2] + 1.0);
            }
        }
    }

    // Seitliche Auflage-Leisten für die PCB-Unterseite (Mitte bleibt frei für Lötstellen)
    translate([wand, wand, boden - eps])
        cube([in_l, auflage_b, auflage_h + eps]);
    translate([wand, box_b - wand - auflage_b, boden - eps])
        cube([in_l, auflage_b, auflage_h + eps]);

    // 2× kleine Anschlag-Rippen an der +X-Wand (halten den C3 beim USB-C-Stecken fest, Antenne bleibt frei!)
    translate([wand + in_l - 0.30, wand + 1.0, boden + auflage_h])
        cube([0.30 + eps, 3.0, 1.4]);
    translate([wand + in_l - 0.30, wand + in_b - 4.0, boden + auflage_h])
        cube([0.30 + eps, 3.0, 1.4]);
}

module deckel() {
    eff_spiel = klick_verschluss ? lippe_spiel : press_lippe_spiel;

    // Im Druckbett liegt die Außenseite auf z=0; mirror([0,1,0]) sorgt dafür,
    // dass Kabelschlitz-Lücke & Rastnasen beim Auflegen (180° um die X-Achse) exakt passen!
    translate([0, box_b, 0])
    mirror([0, 1, 0])
    difference() {
        union() {
            // Deckelplatte
            cube([box_l, box_b, deckel_h]);

            // Einsteck-Lippe (mit Lücke beim Kabelschlitz & Federschlitzen)
            translate([wand + eff_spiel, wand + eff_spiel, deckel_h - eps])
                difference() {
                    cube([in_l - 2 * eff_spiel, in_b - 2 * eff_spiel, lippe_h + eps]);
                    translate([1.3, 1.3, -eps])
                        cube([in_l - 2 * eff_spiel - 2.6, in_b - 2 * eff_spiel - 2.6, lippe_h + 3 * eps]);
                    // Aussparung über dem Kabelschlitz
                    translate([2.0 - eff_spiel, in_b - 2 * eff_spiel - 1.5, -eps])
                        cube([kabel_b, 2.0, lippe_h + 3 * eps]);
                    if (klick_verschluss) {
                        for (p = rast_punkte) {
                            y_cut = (p[3] == 180) ? -eps : (in_b - 2 * eff_spiel - 2.0 + eps);
                            translate([p[0] - (wand + eff_spiel) - p[2] / 2 - rast_schlitz, y_cut, eps])
                                cube([p[2] + 2 * rast_schlitz, 2.0, lippe_h + 2]);
                        }
                    }
                }

            // 3× Federzungen mit Rastnasen
            if (klick_verschluss) {
                for (p = rast_punkte) {
                    translate([p[0], p[1], deckel_h])
                        rotate([0, 0, p[3]])
                            rast_nase_gerade(p[2]);
                }
            }

            // Niederhalter im Deckel (damit der ESP32-C3 komplett wackelfrei sitzt!)
            // 1) Block über dem stabilen Metall-USB-C-Stecker (stoppt 0,30 mm darüber)
            translate([wand + 0.5, box_b / 2 + usb_offset_y - 3.0, deckel_h - eps])
                cube([3.5, 6.0, (innen_h - auflage_h - 4.16 - 0.30) + eps]);
            // 2) Zwei schmale Stützen auf der Antennen-Seite (nur auf nackter PCB-Ecke zwischen
            //    Pin-Reihen & Keramik-Antenne! stoppt 0,35 mm über PCB)
            translate([wand + in_l - 3.2, wand + 3.4, deckel_h - eps])
                cube([2.4, 2.2, (innen_h - auflage_h - 1.01 - 0.35) + eps]);
            translate([wand + in_l - 3.2, wand + in_b - 5.6, deckel_h - eps])
                cube([2.4, 2.2, (innen_h - auflage_h - 1.01 - 0.35) + eps]);
        }

        // Kleine Öffnungs-Kerbe außen an der -Y-Kante
        if (klick_verschluss) {
            translate([box_l / 2 - 2.5, -eps, deckel_h - 0.8])
                cube([5.0, 0.85, 0.8 + eps]);
        }

        // Kleine Kühl-/LED-Öffnung über der Platine
        translate([wand + 6.0, box_b / 2, -eps])
            cylinder(d = 3.0, h = deckel_h + 2 * eps);
        translate([wand + 12.0, box_b / 2 - 4.0, -eps])
            cube([2.0, 8.0, deckel_h + 2 * eps]);
    }
}

if (teil == "unterteil") {
    unterteil();
} else if (teil == "deckel") {
    deckel();
} else {
    translate([-(box_l + 3), 0, 0]) unterteil();
    translate([3, 0, 0]) deckel();
}
