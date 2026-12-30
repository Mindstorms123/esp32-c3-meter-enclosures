// L-förmiger Gaszähler-Halter & Gehäuse für GMT BK-G4 M / Elster BK-G4 (NG-4701BM0443, DIN EN 1359:2007)
// Passgenau konstruiert für das NG-4701BM0443-Zählwerk inkl. Einlass-Stufe:
//   - Metalllippe -> Unterkante Schraubenlasche:  40,0 mm (Gehäuse + Arm = 39,2 mm!)
//   - Metalllippe -> Oberkante Schraubenlasche:   48,0 mm (Lasche = 8,0 mm dick)
//   - Unterkante weißes Zählwerk -> Oberkante:    28,0 mm (→ Außen-Unterkante bei y = 19,9 mm!)
//   - Eingelassene Sensor-Stufe ("Einlass"):      +2,6 mm höher (y = 22,5 mm), Breite 30,5 mm
//                                                 (x = -52,8 .. -22,3 mm links vom Schraubenloch)
//   - Rechte Seite (unter der Schraubenlasche):   ESP32-C3 Super Mini Box (EXAKT 23,4 × 18,6 mm!)
//                                                 + USB-C frei nach RECHTS (+X)
//                                                 + Klick-Deckel (4× 45°-Schnappzungen)
//                                                 + M5-Klemmarm oben mit 45°-Tropfenloch
//   - Linke Seite (passgenau im Einlass):         29,4 mm breiter Stufen-Kopf taucht direkt in den
//                                                 Einlass unterm Zählwerk ein (Mitte bei -38,5 mm,
//                                                 genau unter der roten '0'-Rolle!).
//                                                 Passgenaue 23,6-mm-Mulde für Meder MK04-1A71B
//                                                 (kein Kleben, keine losen Klötzchen nötig!).
//
// Koordinaten: x = 0 ist Mitte Schraubenloch | y = 0 ist Oberkante Metalllippe | z = 0 ist Rückseite.
// Druck: PETG, 0,2 mm Schichthöhe, flach auf Rückseite (z = 0), OHNE Stützen!

/* [Ausgabe] */
teil = "beide_nebeneinander"; // [unterteil, deckel, beide_nebeneinander]

/* [Gaszähler-Maße NG-4701BM0443 (am Foto + gedrucktem Testteil exakt nachgemessen!)] */
gesamthoehe = 42.0;        // Gesamthöhe inkl. Schraub-Stutzen (ragt 2,5 mm in die hohle Lasche!)
arm_schulter_y = 39.5;     // Schulter/Kante des Arms bleibt auf 39,5 mm (Anschlag an der Blechkante!)
arm_breite = 10.0;         // Breite des M5-Klemmarms (sitzt exakt mittig unterm Loch!)
stutzen_t = 11.1;          // Tiefe des Stutzens ab Rückseite (z=0..11,1 mm, symmetrisch um Loch bei z=5,55 mm -> lässt 5 mm Kante vorn!)
schraube_d = 4.5;          // 4,5 mm für M5-Gewinde direkt im PETG (oder 5,4 mm Durchgang)
schraube_z_versatz = -2.5; // Loch 2,5 mm weiter Richtung Rückseite (fluchtet exakt mit Laschen-Loch!)
c3_links_x = -5.0;         // Linke Außenkante C3-Box (~1,2 mm Luft zum Zählwerk!)

/* [Einlass-Stufe & gekürzter Reed-Sensor Meder MK04-1A66B (23,0 × 5,0 × 7,0 mm, ohne Lasche!)] */
reed_l = 23.0;             // Länge des Sensors (waagerecht in X)
reed_b = 7.0;              // Dicke des Sensors (Tiefe von hinten nach vorne in Z)
reed_h = 5.0;              // Höhe des Sensors (senkrecht in Y -> schmal nach oben in den IN-Z61-Schacht!)
reed_spiel = 0.6;
reed_mitte_x = -38.5;      // Mitte des 33-mm-IN-Z61-Schachts unter den roten Rollen
einlass_links_x = -52.2;   // Außenkante links
einlass_rechts_x = -22.8;  // Außenkante rechts
einlass_oben_y = 21.8;     // Oberkante schmale Sensor-Zunge (Sensor ragt bis y=23,0 mm direkt in die Mulde!)
reed_y0_wunsch = 18.0;     // Unterkante MK04-1A66B (exakt aus Foto vom 30.12.2026: +3,6 mm höher als vorher!)
steg_oben_y = 17.4;        // Oberkante Grundkörper & Deckel (vordere 3 leere Kammern bleiben frei!)
arm_unten_y = 9.9;         // Durchgehende Unterkante (~11,5 mm Luft über Metalllippe!)

/* [ESP32-C3 Super Mini] */
c3_pcb_l = 22.8;
c3_pcb_b = 18.0;
c3_spiel = 1.2;            // Innenraum: 24,0 (X) × 19,2 (Y) mm (mehr Luft für Lötstellen & Kabel!)
auflage_h = 2.5;           // Auflage-Leisten (+1,0 mm extra Luft unter der Platine für Lötstellen!)
auflage_b = 1.6;
usb_b = 11.2;              // USB-C Ausschnitt Breite (abgerundet)
usb_h = 4.8;               // USB-C Ausschnitt Höhe (Radius = 2,4 mm)
usb_offset_y = -0.25;      // Buchse sitzt 0,25 mm außermittig

/* [Gehäuse & Deckel] */
wand = 1.8;
rueckwand = 1.6;
innen_t = 14.5;                  // Innen-Tiefe der C3-Box (reichlich Platz für ESP32-C3 + Lötstellen/Kabel!)
deckel_h = 1.8;
lippe_h = 2.0;
lippe_spiel = 0.20;

/* [Klick-Verschluss (stützenfrei, ohne Kleben)] */
klick_verschluss = true;
press_lippe_spiel = 0.08;
rast_z = 3.20;             // Abstand Deckel-Innenseite zur Mitte der Rastnase (sanftes Federn)
rast_tiefe = 0.45;         // Tiefe der Rastnut im Unterteil (lässt >= 1,35 mm Restwand)
rast_nut_mitte = 0.80;     // Gerade Mittelhöhe der Rastnut
rast_nase = 0.52;          // Überstand der Rastnase über die Lippe (0,32 mm Einrastweg)
rast_nase_mitte = 0.50;    // Gerade Mittelhöhe der Rastnase
rast_wand = 1.0;           // Dicke der Federzunge (2 saubere PETG-Wände)
rast_zunge_h = 4.30;       // Gesamthöhe der Federzunge (~7,7 mm Luft über ESP32-Platine)
rast_schlitz = 1.0;        // Breite der Federschlitze in der Führungs-Lippe

/* [Qualität] */
$fn = 64;
eps = 0.05;

// Abgeleitete Maße
c3_in_x = c3_pcb_l + c3_spiel;                 // 23,4 mm
c3_in_y = c3_pcb_b + c3_spiel;                 // 18,6 mm
c3_x0 = c3_links_x + wand;                     // -3,2 mm
c3_x1 = c3_x0 + c3_in_x;                       // +20,2 mm
c3_rechts_x = c3_x1 + wand;                    // +22,0 mm
c3_oben_y = c3_in_y + 2 * wand;                // 22,2 mm (rechts vom Zählwerk -> kein Anstoßen!)
box_t = rueckwand + innen_t;                   // 16,1 mm Tiefe Unterteil

arm_hoehe = arm_schulter_y - c3_oben_y;        // 17,3 mm Schulter-Arm über C3-Box
stutzen_hoehe = gesamthoehe - arm_schulter_y;  // 2,5 mm erhöhter Schraub-Stutzen in der hohlen Lasche
schraubloch_tiefe = min(16.0, max(6.0, (gesamthoehe - c3_oben_y) - 4.0)); // lässt >= 4 mm Restwand zum C3-Fach

reed_in_x = reed_l + reed_spiel;               // 23,6 mm (passgenau für gekürzten MK04-1A66B!)
reed_in_y = reed_h + 0.6;                      // 5,6 mm (oben offen in den IN-Z61-Schacht!)
reed_in_z = reed_b + 0.6;                      // 7,6 mm (bündig hinten an Rückwand z=1,6..9,2 mm!)
reed_zunge_t = rueckwand + reed_in_z + 0.4;    // 9,6 mm schmale IN-Z61-Zunge (passt in den ~11-mm-Schacht!)
reed_x0 = reed_mitte_x - reed_in_x / 2;        // -50,3 mm
reed_x1 = reed_mitte_x + reed_in_x / 2;        // -26,7 mm
reed_y0 = reed_y0_wunsch;                      // 18,0 mm (Sensor sitzt bei y=18,0..23,0 mm -> exakte Schalt-Position!)

kanal_unten_y = 12.2;                          // Kabelkanal im Mittelsteg (2,3 mm Boden, 1,0 mm Wand oben)
kanal_oben_y = 16.4;                           // führt ins C3-Fach (mit senkrechtem Fallschacht ab reed_x1!)

gesamt_b = c3_rechts_x - einlass_links_x;      // 74,2 mm Gesamtbreite

echo(str("Gesamt: ", gesamt_b, " mm breit × ", gesamthoehe, " mm hoch × ", box_t + deckel_h, " mm tief"));
echo(str("Einlass-Kopf: x=", einlass_links_x, "..", einlass_rechts_x, " mm (", einlass_rechts_x-einlass_links_x, " mm breit), y=", arm_unten_y, "..", einlass_oben_y, " mm"));
echo(str("Reed-Mulde: x=", reed_x0, "..", reed_x1, " mm (Mitte ", reed_mitte_x, " mm) | C3-Box: x=", c3_links_x, "..", c3_rechts_x, " mm"));

// --- Hilfsmodule ---
// Waagerechtes 45°-Tropfenloch entlang +Y (Spitze zeigt beim Drucken exakt nach oben +Z!)
module tropfen_loch_y(d, h) {
    r = d / 2;
    s = r * sqrt(2);
    t = r * sqrt(2) / 2;
    rotate([-90, 0, 0])
        linear_extrude(height = h)
            hull() {
                circle(r = r);
                polygon([
                    [-t, -t],
                    [ t, -t],
                    [ 0, -s]
                ]);
            }
}

// Gerade Rastnut: Innenwand bei lokal y=0, Vollmaterial in +Y, Oberkante bei z=0
module rast_nut_gerade(b, tiefe = rast_tiefe) {
    rotate([0, -90, 0])
        linear_extrude(height = b, center = true)
            polygon([
                [-rast_z + rast_nut_mitte / 2 + tiefe, -eps],
                [-rast_z + rast_nut_mitte / 2,         tiefe],
                [-rast_z - rast_nut_mitte / 2,         tiefe],
                [-rast_z - rast_nut_mitte / 2 - tiefe, -eps]
            ]);
}

// Gerade Federzunge mit Rastnase: Innenwand-Referenz bei lokal y=0, +Z nach oben ins Gehäuse
module rast_nase_gerade(b, nase = rast_nase) {
    y_lip = -lippe_spiel;
    rotate([0, -90, 0])
        linear_extrude(height = b, center = true)
            polygon([
                [-eps,                                y_lip - rast_wand],
                [-eps,                                y_lip],
                [rast_z - rast_nase_mitte / 2 - nase, y_lip],
                [rast_z - rast_nase_mitte / 2,        y_lip + nase],
                [rast_z + rast_nase_mitte / 2,        y_lip + nase],
                [rast_z + rast_nase_mitte / 2 + nase, y_lip],
                [rast_zunge_h - 0.30,                 y_lip],
                [rast_zunge_h,                        y_lip - 0.30],
                [rast_zunge_h,                        y_lip - rast_wand]
            ]);
}

// 5. Rastpunkt links unter dem Reed-Sensor (im massiven Sockel unter der MK04-1A71B-Auflage!)
// Extra breit & stramm, damit das linke Deckel-Ende bombenfest sitzt und nicht wackelt!
rast_reed_x = reed_mitte_x;    // -38,5 mm (mittig unter der roten '0'-Rolle)
rast_reed_y = 11.7;            // lässt 1,25 mm Restwand bei 0,55 mm Nuttiefe und 0,7 mm Federluft bis y=13,6!
rast_reed_b = 9.0;             // extra breite Federzunge (9 mm statt 6 mm)
rast_reed_tasche_b = 9.8;      // nur 0,4 mm seitliche Luft je Seite -> führt den Deckel spielfrei!
rast_reed_tasche_t = 5.0;      // Taschentiefe ab Oberkante (Zunge geht bis 4,3 mm)
rast_reed_nut_tiefe = 0.55;    // tiefere Nut für satten Klick
rast_reed_nase = 0.65;         // kräftigere Rastnase (0,45 mm Einrastweg!)

// 4 symmetrische Rastpunkte an der C3-Box: [x_mitte, y_wand, breite, rotation_z]
rast_c3_lx = c3_x0 + 6.7;
rast_c3_rx = c3_x0 + 16.7;
rast_punkte = [
    [rast_c3_lx, wand,           6.0, 180],
    [rast_c3_rx, wand,           6.0, 180],
    [rast_c3_lx, wand + c3_in_y, 6.0,   0],
    [rast_c3_rx, wand + c3_in_y, 6.0,   0]
];

module aussen_platte(z_h, mit_zunge = false) {
    // Rechte C3-Box
    translate([c3_links_x, 0, 0])
        cube([c3_rechts_x - c3_links_x, c3_oben_y, z_h]);

    // Durchgehender Grundkörper links bis zur Oberkante steg_oben_y (Deckel schließt hier bündig!)
    translate([einlass_links_x, arm_unten_y, 0])
        cube([c3_links_x - einlass_links_x + eps, steg_oben_y - arm_unten_y, z_h]);

    // Schmale hintere IN-Z61-Zunge (nur z=0..reed_zunge_t -> passt hinten in den ~11-mm-Schacht!)
    if (mit_zunge) {
        translate([einlass_links_x, steg_oben_y - eps, 0])
            cube([einlass_rechts_x - einlass_links_x, einlass_oben_y - steg_oben_y + eps, reed_zunge_t]);
    }
}

module unterteil() {
    difference() {
        union() {
            aussen_platte(box_t, mit_zunge = true);

            // Klemmarm direkt unter der weißen Schraubenlasche (Mitte exakt bei x = 0!)
            translate([-arm_breite / 2, c3_oben_y - eps, 0])
                cube([arm_breite, arm_hoehe + eps, box_t]);

            // Erhöhter Schraub-Stutzen (bündig an Rückseite z=0 für stützenfreien Druck,
            // lässt vorn bei y=39,5 mm die 5-mm-Anschlagkante für die umgekantete Lasche!)
            translate([-arm_breite / 2, arm_schulter_y - eps, 0])
                cube([arm_breite, stutzen_hoehe + eps, stutzen_t]);
        }

        // --- ESP32-C3 Super Mini Innenraum (24,0 × 19,2 mm) ---
        translate([c3_x0, wand, rueckwand])
            cube([c3_in_x, c3_in_y, innen_t + eps]);

        // Abgerundeter USB-C-Ausschnitt (Stadium-Form) frei nach RECHTS (+X)
        translate([c3_x1 - eps, wand + c3_in_y / 2 + usb_offset_y, rueckwand + auflage_h - 0.1 + usb_h / 2])
            rotate([0, 90, 0])
                hull() {
                    translate([0, -(usb_b - usb_h) / 2, 0]) cylinder(d = usb_h, h = wand + 2 * eps);
                    translate([0,  (usb_b - usb_h) / 2, 0]) cylinder(d = usb_h, h = wand + 2 * eps);
                }

        // --- Schmale Reed-Sensor-Mulde hinten an der Rückwand (z=1,6..9,2 mm, y=18,0..23,0 mm, oben offen!) ---
        translate([reed_x0, reed_y0, rueckwand])
            cube([reed_in_x, reed_in_y + 2 * eps, innen_t + eps]);

        // Vordere Aufnahme für den Deckel-Niederhalter-Fuß (y=15,8..18,0 mm, z=8,6..16,1 mm)
        // -> lässt einen 8,6 mm tiefen massiven Boden unter dem Sensor stehen und verhindert Kollision!
        translate([reed_x0 + 0.3, steg_oben_y - 1.6, rueckwand + reed_b])
            cube([reed_in_x - 0.6, (reed_y0 - (steg_oben_y - 1.6)) + eps, (innen_t - reed_b) + eps]);

        // Kabelkanal vom Sensor rechts durch den Mittelsteg ins C3-Fach
        translate([reed_x1 - eps, kanal_unten_y, rueckwand + 1.0])
            cube([c3_x0 - reed_x1 + 2 * eps, kanal_oben_y - kanal_unten_y, innen_t - 1.0 + eps]);

        // Senkrechter Kabel-Fallschacht direkt rechts neben der Sensor-Mulde (y=12,2..21,8 mm)
        // -> das weiße Zwillingskabel fällt knickfrei vom hochgesetzten Sensor in den Mittelsteg-Kanal!
        translate([reed_x1 - eps, kanal_unten_y - eps, rueckwand + 1.0])
            cube([einlass_rechts_x - reed_x1 + 2 * eps, einlass_oben_y - kanal_unten_y + 2 * eps, innen_t - 1.0 + eps]);

        // --- M5-Schraubloch im Klemmarm (45°-Tropfenform, um 2,5 mm nach hinten versetzt!) ---
        translate([0, gesamthoehe - schraubloch_tiefe, box_t / 2 + schraube_z_versatz])
            tropfen_loch_y(schraube_d, schraubloch_tiefe + 1.0);

        // --- 5. Rast-Tasche & tiefere Nut links unter dem Reed-Sensor ---
        if (klick_verschluss) {
            translate([rast_reed_x - rast_reed_tasche_b / 2, rast_reed_y, box_t - rast_reed_tasche_t])
                cube([rast_reed_tasche_b, reed_y0 - rast_reed_y + eps, rast_reed_tasche_t + eps]);
            translate([rast_reed_x, rast_reed_y, box_t])
                rotate([0, 0, 180])
                    rast_nut_gerade(rast_reed_b + 0.6, rast_reed_nut_tiefe);
        }

        // --- 4× Rastnuten für Klick-Verschluss ---
        if (klick_verschluss) {
            for (p = rast_punkte) {
                translate([p[0], p[1], box_t])
                    rotate([0, 0, p[3]])
                        rast_nut_gerade(p[2] + 1.0);
            }
        }
    }

    // Auflage-Leisten oben & unten im C3-Fach (Mitte bleibt frei für Lötstellen)
    translate([c3_x0, wand, rueckwand - eps])
        cube([c3_in_x, auflage_b, auflage_h + eps]);
    translate([c3_x0, wand + c3_in_y - auflage_b, rueckwand - eps])
        cube([c3_in_x, auflage_b, auflage_h + eps]);

    // 2× kleine Anschlag-Rippen an der -X-Wand (halten den C3 beim USB-C-Stecken fest, Antenne bleibt frei!)
    translate([c3_x0 - eps, wand + 1.0, rueckwand + auflage_h])
        cube([0.30, 3.0, 1.4]);
    translate([c3_x0 - eps, wand + c3_in_y - 4.0, rueckwand + auflage_h])
        cube([0.30, 3.0, 1.4]);
}

module deckel() {
    eff_spiel = klick_verschluss ? lippe_spiel : press_lippe_spiel;

    // Im Druckbett liegt die Außenseite auf z=0; mirror([0,1,0]) sorgt dafür,
    // dass Stufen-Form, Kabel-Lücke & Rastnasen beim Auflegen (180° um X-Achse) exakt passen!
    mirror([0, 1, 0])
    difference() {
        union() {
            // Gemeinsame Deckelplatte (C3-Box + Mittelsteg + Einlass-Kopf)
            aussen_platte(deckel_h);

            // Einsteck-Lippe C3-Fach (mit Lücke links für Kabelkanal & Federschlitzen)
            translate([c3_x0 + eff_spiel, wand + eff_spiel, deckel_h - eps])
                difference() {
                    cube([c3_in_x - 2 * eff_spiel, c3_in_y - 2 * eff_spiel, lippe_h + eps]);
                    translate([1.3, 1.3, -eps])
                        cube([c3_in_x - 2 * eff_spiel - 2.6, c3_in_y - 2 * eff_spiel - 2.6, lippe_h + 3 * eps]);
                    // Lücke links für Kabelkanal vom Sensor-Arm
                    translate([-eps, (kanal_unten_y - 0.5) - (wand + eff_spiel), -eps])
                        cube([2.0, (kanal_oben_y - kanal_unten_y) + 1.0, lippe_h + 3 * eps]);
                    if (klick_verschluss) {
                        for (p = rast_punkte) {
                            y_cut = (p[3] == 180) ? -eps : (c3_in_y - 2 * eff_spiel - 2.0 + eps);
                            translate([p[0] - (c3_x0 + eff_spiel) - p[2] / 2 - rast_schlitz, y_cut, eps])
                                cube([p[2] + 2 * rast_schlitz, 2.0, lippe_h + 2]);
                        }
                    }
                }

            // 5. Extra breite & stramme Federzunge links unter dem Reed-Sensor
            if (klick_verschluss) {
                translate([rast_reed_x, rast_reed_y, deckel_h])
                    rotate([0, 0, 180])
                        rast_nase_gerade(rast_reed_b, rast_reed_nase);
            }

            // 4× Federzungen mit Rastnasen
            if (klick_verschluss) {
                for (p = rast_punkte) {
                    translate([p[0], p[1], deckel_h])
                        rotate([0, 0, p[3]])
                            rast_nase_gerade(p[2]);
                }
            }

            // Niederhalter im Deckel für den hochgesetzten Reed-Sensor (y=18,0..20,6 mm bleibt unter der
            // weißen Zählwerk-Kante bei ~21,2 mm; Fuß ab y=16,0 mm verankert fest an der Deckelplatte!)
            translate([reed_x0 + 0.5, steg_oben_y - 1.4, deckel_h - eps])
                cube([reed_in_x - 1.0, 20.6 - (steg_oben_y - 1.4), (innen_t - reed_b - 0.20) + eps]);

            // Niederhalter im Deckel (damit der ESP32-C3 kein Stück mehr klappert!)
            // 1) Breiter Block über dem stabilen Metall-USB-C-Stecker (stoppt ~0,3 mm darüber)
            //    USB-C-Oberkante = rueckwand(1,6) + auflage_h(1,5) + 4,16 = 7,26 mm -> Luft bis 16,1 = 8,84 mm
            translate([c3_x1 - 5.5, wand + c3_in_y / 2 + usb_offset_y - 3.0, deckel_h - eps])
                cube([5.0, 6.0, (innen_t - auflage_h - 4.16 - 0.30) + eps]);
            // 2) Zwei schmale Stützen auf der Antennen-Seite (nur auf nackter PCB-Ecke zwischen
            //    Pin-Reihen & Keramik-Antenne! PCB-Oberkante = 4,11 mm -> Luft bis 16,1 = 11,99 mm)
            translate([c3_x0 + 0.8, wand + 3.4, deckel_h - eps])
                cube([2.4, 2.2, (innen_t - auflage_h - 1.01 - 0.35) + eps]);
            translate([c3_x0 + 0.8, wand + c3_in_y - 5.6, deckel_h - eps])
                cube([2.4, 2.2, (innen_t - auflage_h - 1.01 - 0.35) + eps]);
        }

        // Kleine Öffnungs-Kerben unten (C3-Box + Einlass-Kopf)
        if (klick_verschluss) {
            translate([c3_x0 + c3_in_x / 2 - 2.5, -eps, deckel_h - 0.8])
                cube([5.0, 0.85, 0.8 + eps]);
            translate([rast_reed_x - 2.5, arm_unten_y - eps, deckel_h - 0.8])
                cube([5.0, 0.85, 0.8 + eps]);
        }

        // Kleines LED-/Lüftungsloch über dem C3 Super Mini
        translate([c3_x0 + 6.0, wand + c3_in_y / 2, -eps])
            cylinder(d = 3.0, h = deckel_h + 2 * eps);
        translate([c3_x0 + 13.0, wand + c3_in_y / 2 - 4.0, -eps])
            cube([2.0, 8.0, deckel_h + 2 * eps]);
    }
}

if (teil == "unterteil") {
    unterteil();
} else if (teil == "deckel") {
    deckel();
} else {
    translate([0,  3, 0]) unterteil();
    translate([0, -3, 0]) deckel();
}
