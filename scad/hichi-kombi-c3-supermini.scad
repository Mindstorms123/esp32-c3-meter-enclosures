// EIN Kombi-Gehäuse aus einem Guss (keine Schrauben, kein Kleben – mit Klick-Deckel!):
//   Links:  Hichi IR-Lesekopf TTL (Ø 27 mm) mit 6× Ø 5 × 2 mm Neodym-Magneten
//   Rechts: ESP32-C3 Super Mini (exakt nach esp32-c3-supermini.step)
//   Dazu:   1 gemeinsamer Steckdeckel für beide Kammern
//
// Passend für dein Setup:
//   - 1× DIESES Kombi-Gehäuse drucken (WMZ 1 + C3 Super Mini #2)
//   - 2× hichi-lesekopf-5mm-magnete.scad drucken (WMZ 2 & WMZ 3, nur Sensor + Magnete)
//   - 1× Gaszähler-Halter BK-G4 M + C3 Super Mini (fertige Printables/Thingiverse-Vorlage)
//
// Nutzung in MakerWorld Parametric Model Maker:
//   Datei hochladen -> Generate -> 3MF/STL -> in Bambu Studio (PETG, 0.2 mm, OHNE Stützen) drucken.

/* [Ausgabe] */
teil = "beide_nebeneinander"; // [unterteil, deckel, faceplate, beide_nebeneinander]
// Klick-Faceplate über den 6 Magneten (schützt Wärmezähler & hält Magnete ohne Kleben!)
mit_faceplate = false;
faceplate_h = 0.4;       // 2 saubere PETG-Schichten (0,2 mm) -> volle Magnetkraft, top Schutz!

/* [Magnete (6 Stück pro Kopf, 18 Stück = 3 Köpfe)] */
magnet_anzahl = 6;
magnet_d = 6.0;          // Durchmesser deiner Magnete in mm (Foto-Messung: ~5,9–6,0 mm!)
magnet_h = 2.0;          // 0,2 cm Dicke (kurz nachmessen, falls 3,0 mm!)
magnet_spiel = 0.05;     // Leichte Presspassung (+0.05 mm -> 6,05 mm: Magnete lassen sich leicht reindrücken & sitzen fest!)
magnet_recess = 0.0;     // 0.0 = bündig; 0.2 = leicht versenkt

/* [Hichi IR-Platine (links)] */
pcb_d = 28.2;            // Foto-Messung: tatsächlicher Platinen-Ø ist ~28,2 mm (vorher 27,0 war zu eng!)
pcb_spiel = 0.6;         // Innenraum: 28,8 mm für entspanntes Einlegen
pcb_kerbe_winkel = [90, 270]; // Halbe Rand-Löcher links/rechts quer zur ESP32-Achse (Verdrehsicherung!)
pcb_kerbe_d = 2.8;       // Passnase Ø 2,8 mm für die ~3,4-mm-Halblöcher der Platine
pcb_kerbe_tiefe = 1.2;   // Überstand in die Platinen-Kammer
pcb_kerbe_h = 3.2;       // Höhe über Platinen-Boden (endet weit unter der Deckel-Lippe!)
ir_fenster_d = 14.0;
trennwand_h = 0.6;       // Isolierschicht zwischen Magneten und Platine

/* [ESP32-C3 Super Mini (rechts, exakt nach esp32-c3-supermini.step)] */
// PCB: 22.80 × 18.00 × 1.01 mm | USB-C: 8.94 mm breit, 4.16 mm hoch, Mitte bei y = 8.75 mm
// Einbau um 90° gedreht: USB-C zeigt nach unten (-Y), Keramik-Antenne frei nach oben (+Y)!
c3_pcb_l = 22.8;
c3_pcb_b = 18.0;
c3_spiel = 0.6;          // Innenraum: 18.6 (X) × 23.4 (Y) mm
auflage_h = 1.5;         // Auflage-Leisten für Lötstellen-Freiraum unter der Platine
auflage_b = 1.6;
usb_b = 11.2;            // USB-C Ausschnitt Breite (abgerundet, für dickere Stecker)
usb_h = 4.8;             // USB-C Ausschnitt Höhe (Radius = 2.4 mm)
usb_offset_x = -0.25;    // Buchse sitzt 0.25 mm außermittig

/* [Gehäuse & Kabel] */
wand = 1.8;
antenne_wand = 1.2;      // dünnere Wand vor der Keramik-Antenne (besseres WLAN)
c3_boden = 1.6;
innen_h = 9.0;           // Höhe Innenraum C3 (Unterteil gesamt = 10.6 mm)
deckel_h = 1.8;
lippe_h = 2.0;
lippe_spiel = 0.20;
kabel_kanal_b = 5.5;     // interner Kabeldurchgang zwischen Hichi & C3
kabel_aussen_b = 9.5;    // äußerer Schlitz (+X) für die Kabel zu WMZ 2 & WMZ 3

/* [Klick-Verschluss (stützenfrei, ohne Kleben)] */
klick_verschluss = true; // true = Schnapp-Rastung (4× Federzunge) | false = glatte Press-Lippe
press_lippe_spiel = 0.08;// Nur bei klick_verschluss = false (stramme Presspassung)
rast_bogen = 22;         // Breite der 2 Hichi-Rastnasen in Grad (~5,3 mm)
rast_schlitz_winkel = 4.2; // Federschlitz an Hichi-Lippe in Grad (~1,0 mm)
rast_z = 2.65;           // Abstand von der Deckel-Innenseite zur Mitte der Rastnase
rast_tiefe = 0.45;       // Tiefe der Rastnut (lässt >= 1,35 mm Restwand)
rast_nut_mitte = 0.80;   // Gerade Mittelhöhe der Rastnut
rast_nase = 0.52;        // Überstand der Rastnase über die Lippe (0,32 mm Einrastweg)
rast_nase_mitte = 0.50;  // Gerade Mittelhöhe der Rastnase
rast_wand = 1.0;         // Dicke der Federzunge (2 saubere PETG-Wände)
rast_zunge_h = 3.70;     // Gesamthöhe der Federzunge (klar über Platinenrand & USB-C fern!)
rast_hichi_winkel = [125, 235]; // Links oben & links unten am runden Hichi-Kopf
rast_c3_y = 6.5;         // Obere Hälfte der C3-Kammer (fern von USB-C, Antennenwand & Kabelschlitz!)
rast_c3_b_links = 5.0;   // Breite Rastzunge an -X Trennwand
rast_c3_b_rechts = 5.4;  // Breite Rastzunge an +X Außenwand
rast_schlitz = 1.0;      // Breite der geraden Federschlitze

/* [Qualität] */
$fn = 96;
eps = 0.05;

// Abgeleitete Maße
pcb_raum_d = pcb_d + pcb_spiel;
hichi_boden_h = magnet_h + magnet_recess + trennwand_h;
unterteil_h = c3_boden + innen_h;
hichi_raum_h = unterteil_h - hichi_boden_h;

magnet_tasche_d = magnet_d + magnet_spiel;
magnet_tasche_h = magnet_h + magnet_recess;
magnet_ring_r = ir_fenster_d / 2 + 1.0 + magnet_tasche_d / 2;
aussen_d = pcb_raum_d + 2 * 2.0;  // 32.8 mm runder Sensorkopf (2 mm Wand bei Ø 28,8 mm Kammer)

in_x = c3_pcb_b + c3_spiel;       // 18.6 mm
in_y = c3_pcb_l + c3_spiel;       // 23.4 mm
c3_x0 = 16.6;                     // Trennwand zur Hichi-Kammer = 2.2 mm dick (angepasst an pcb_raum_d = 28.8!)
c3_x1 = c3_x0 + in_x;             // 34.6 mm
c3_y0 = -in_y / 2;                // -11.7 mm (USB-C Seite)
c3_y1 =  in_y / 2;                // +11.7 mm (Antennen-Seite)
c3_x_mitte = (c3_x0 + c3_x1) / 2;

echo(str("Außenmaße gesamt: ", (c3_x1 + wand + aussen_d / 2), " × ", aussen_d, " × ", unterteil_h + deckel_h, " mm"));

module aussen_profil(h) {
    // Runder Sensorkopf geht weich (hull) in das rechteckige C3-Fach über
    hull() {
        cylinder(d = aussen_d, h = h);
        translate([c3_x0 - wand, c3_y0 - wand, 0])
            cube([2.0, in_y + wand + antenne_wand, h]);
    }
    translate([c3_x0 - wand, c3_y0 - wand, 0])
        cube([in_x + 2 * wand, in_y + wand + antenne_wand, h]);
}

module magnet_taschen() {
    for (i = [0 : magnet_anzahl - 1]) {
        rotate([0, 0, i * 360 / magnet_anzahl])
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

// --- Klick-Verschluss-Helfer (45°-Schrägen, 100% stützenfrei) ---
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

// Faceplate-Klick-Geometrie (rastet im Ø 14 mm IR-Fenster zwischen den Magneten bei 30°/150°/270° ein!)
fp_winkel_liste = [30, 150, 270];
fp_bogen = 24;
fp_spiel = 0.15;
fp_z = 1.50;
fp_tiefe = 0.35;
fp_nut_mitte = 0.50;
fp_nase = 0.40;
fp_nase_mitte = 0.25;
fp_wand = 0.90;
fp_zunge_h = 2.15;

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
            cylinder(d = aussen_d - 0.2, h = faceplate_h);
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
        aussen_profil(unterteil_h);

        // --- Linke Kammer: Hichi IR-Lesekopf ---
        // Zentrales IR-Fenster
        translate([0, 0, -eps])
            cylinder(d = ir_fenster_d, h = hichi_boden_h + 2 * eps);
        translate([0, 0, -eps])
            cylinder(d1 = ir_fenster_d + 0.8, d2 = ir_fenster_d, h = 0.6);

        // 6× Taschen für 5 × 2 mm Neodym-Magnete (von unten einpressen)
        magnet_taschen();

        // Runder Platinenraum (27,6 mm)
        translate([0, 0, hichi_boden_h])
            cylinder(d = pcb_raum_d, h = hichi_raum_h + eps);

        // --- Rechter Raum: ESP32-C3 Super Mini ---
        translate([c3_x0, c3_y0, c3_boden])
            cube([in_x, in_y, innen_h + eps]);

        // Abgerundeter USB-C-Ausschnitt (Stadium-Form) unten (-Y)
        translate([c3_x_mitte + usb_offset_x, c3_y0 - wand - eps, c3_boden + auflage_h - 0.1 + usb_h / 2])
            rotate([-90, 0, 0])
                hull() {
                    translate([-(usb_b - usb_h) / 2, 0, 0]) cylinder(d = usb_h, h = wand + 2 * eps);
                    translate([ (usb_b - usb_h) / 2, 0, 0]) cylinder(d = usb_h, h = wand + 2 * eps);
                }

        // Kabelschlitz rechts (+X, nahe USB-Seite – weit weg von der Antenne!)
        translate([c3_x1 - eps, c3_y0 + 2.0, unterteil_h - 4.8])
            cube([wand + 2 * eps, kabel_aussen_b, 4.8 + eps]);

        // Interner Kabelkanal zwischen Hichi-Platine und C3-Fach (oben offen)
        translate([pcb_raum_d / 2 - 1.5, -kabel_kanal_b / 2, hichi_boden_h])
            cube([c3_x0 - pcb_raum_d / 2 + 3.0, kabel_kanal_b, unterteil_h]);

        // 4× Rastnuten für Klick-Verschluss (2× Hichi links, 2× C3 obere Hälfte)
        if (klick_verschluss) {
            for (ang = rast_hichi_winkel) {
                rotate([0, 0, ang])
                    translate([0, 0, unterteil_h])
                        rast_nut_bogen(pcb_raum_d / 2, rast_bogen + 2);
            }
            // C3 -X Trennwand (massiv >= 3,2 mm zur Hichi-Kammer)
            translate([c3_x0, rast_c3_y, unterteil_h])
                rotate([0, 0, 90])
                    rast_nut_gerade(rast_c3_b_links + 1.0);
            // C3 +X Außenwand (lässt 1,35 mm Restwand, fern vom Kabelschlitz)
            translate([c3_x1, rast_c3_y, unterteil_h])
                rotate([0, 0, -90])
                    rast_nut_gerade(rast_c3_b_rechts + 1.0);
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
        translate([0, 0, hichi_boden_h - eps])
            cylinder(d = pcb_raum_d + 0.4, h = pcb_kerbe_h + 0.2);
        pcb_verdrehschutz(hichi_boden_h);
    }

    // Auflage-Leisten links & rechts im C3-Fach (Mitte bleibt frei für Lötstellen)
    translate([c3_x0, c3_y0, c3_boden - eps])
        cube([auflage_b, in_y, auflage_h + eps]);
    translate([c3_x1 - auflage_b, c3_y0, c3_boden - eps])
        cube([auflage_b, in_y, auflage_h + eps]);

    // 2× kleine Anschlag-Rippen an der +Y-Wand (halten den C3 beim USB-C-Stecken fest, Antenne bleibt frei!)
    translate([c3_x0 + 1.0, c3_y1 - 0.30, c3_boden + auflage_h])
        cube([3.0, 0.30 + eps, 1.4]);
    translate([c3_x1 - 4.0, c3_y1 - 0.30, c3_boden + auflage_h])
        cube([3.0, 0.30 + eps, 1.4]);
}

module deckel() {
    eff_spiel = klick_verschluss ? lippe_spiel : press_lippe_spiel;
    hichi_lip_aussen_d = pcb_raum_d - 2 * eff_spiel;
    hichi_lip_innen_d = hichi_lip_aussen_d - 2.6;

    // Im Druckbett liegt die Außenseite auf z=0; mirror([0,1,0]) sorgt dafür,
    // dass der Deckel beim Auflegen (180° um die X-Achse klappen) exakt passt!
    mirror([0, 1, 0])
    difference() {
        union() {
            // Gemeinsame Deckelplatte
            aussen_profil(deckel_h);

            // Einsteck-Lippe links (Hichi-Kammer)
            translate([0, 0, deckel_h - eps])
                difference() {
                    cylinder(d = hichi_lip_aussen_d, h = lippe_h + eps);
                    translate([0, 0, -eps])
                        cylinder(d = hichi_lip_innen_d, h = lippe_h + 3 * eps);
                    // Lücke über dem internen Kabelkanal
                    translate([pcb_raum_d / 2 - 2.5, -(kabel_kanal_b + 1.0) / 2, -eps])
                        cube([4.0, kabel_kanal_b + 1.0, lippe_h + 3 * eps]);
                    // Freischnitte für die 2 Hichi-Federzungen
                    if (klick_verschluss) {
                        for (ang = rast_hichi_winkel) {
                            freiwinkel = rast_bogen + 2 * rast_schlitz_winkel;
                            rotate([0, 0, ang - freiwinkel / 2])
                                translate([0, 0, eps])
                                    rotate_extrude(angle = freiwinkel, convexity = 4)
                                        translate([hichi_lip_innen_d / 2 - 0.5, 0])
                                            square([hichi_lip_aussen_d / 2 - hichi_lip_innen_d / 2 + 1.5, lippe_h + 2]);
                        }
                    }
                }

            // Einsteck-Lippe rechts (C3-Fach)
            translate([c3_x0 + eff_spiel, c3_y0 + eff_spiel, deckel_h - eps])
                difference() {
                    cube([in_x - 2 * eff_spiel, in_y - 2 * eff_spiel, lippe_h + eps]);
                    translate([1.3, 1.3, -eps])
                        cube([in_x - 2 * eff_spiel - 2.6, in_y - 2 * eff_spiel - 2.6, lippe_h + 3 * eps]);
                    // Lücke über dem internen Kabelkanal
                    translate([-eps, in_y / 2 - eff_spiel - (kabel_kanal_b + 1.0) / 2, -eps])
                        cube([2.0, kabel_kanal_b + 1.0, lippe_h + 3 * eps]);
                    // Lücke über dem äußeren Kabelschlitz (+X)
                    translate([in_x - 2 * eff_spiel - 1.8, 2.0 - eff_spiel, -eps])
                        cube([2.2, kabel_aussen_b, lippe_h + 3 * eps]);
                    // Freischnitte für die 2 C3-Federzungen (münden sauber in die +Y Lippen-Innenseite y = 10.2)
                    if (klick_verschluss) {
                        // -X Trennwand: Freischnitt von Kabelkanal-Lücke bis Lippen-Innenseite (+0.05 mm gegen Koplanar-Kante)
                        translate([-eps, (rast_c3_y - rast_c3_b_links / 2 - rast_schlitz) - (c3_y0 + eff_spiel), eps])
                            cube([2.0, rast_c3_b_links + 2 * rast_schlitz + 0.25, lippe_h + 2]);
                        // +X Außenwand: Freischnitt fern vom Kabelschlitz bis Lippen-Innenseite (+0.05 mm gegen Koplanar-Kante)
                        translate([in_x - 2 * eff_spiel - 1.8, (rast_c3_y - rast_c3_b_rechts / 2 - rast_schlitz) - (c3_y0 + eff_spiel), eps])
                            cube([2.2, rast_c3_b_rechts + 2 * rast_schlitz + 0.05, lippe_h + 2]);
                    }
                }

            // 4× Federzungen mit Rastnasen
            if (klick_verschluss) {
                for (ang = rast_hichi_winkel) {
                    rotate([0, 0, ang])
                        translate([0, 0, deckel_h])
                            rast_nase_bogen(pcb_raum_d / 2, rast_bogen);
                }
                translate([c3_x0, rast_c3_y, deckel_h])
                    rotate([0, 0, 90])
                        rast_nase_gerade(rast_c3_b_links);
                translate([c3_x1, rast_c3_y, deckel_h])
                    rotate([0, 0, -90])
                        rast_nase_gerade(rast_c3_b_rechts);
            }

            // Niederhalter im Deckel (damit der ESP32-C3 komplett wackelfrei sitzt!)
            // 1) Block über dem stabilen Metall-USB-C-Stecker (stoppt 0,30 mm darüber)
            translate([c3_x_mitte + usb_offset_x - 3.0, c3_y0 + 0.5, deckel_h - eps])
                cube([6.0, 3.4, (innen_h - auflage_h - 4.16 - 0.30) + eps]);
            // 2) Zwei schmale Stützen auf der Antennen-Seite (nur auf nackter PCB-Ecke zwischen
            //    Pin-Reihen & Keramik-Antenne! stoppt 0,35 mm über PCB)
            translate([c3_x0 + 3.4, c3_y1 - 3.2, deckel_h - eps])
                cube([2.2, 2.4, (innen_h - auflage_h - 1.01 - 0.35) + eps]);
            translate([c3_x1 - 5.6, c3_y1 - 3.2, deckel_h - eps])
                cube([2.2, 2.4, (innen_h - auflage_h - 1.01 - 0.35) + eps]);
        }

        // Kleine Öffnungs-Kerbe außen links am Hichi-Kopf (180°)
        if (klick_verschluss) {
            translate([-aussen_d / 2 - eps, -2.2, deckel_h - 0.8])
                cube([0.85, 4.4, 0.8 + eps]);
        }

        // Kleines LED-/Lüftungsloch über dem C3-Fach
        translate([c3_x_mitte, c3_y0 + 6.0, -eps])
            cylinder(d = 3.0, h = deckel_h + 2 * eps);
        translate([c3_x_mitte - 4.0, c3_y0 + 13.0, -eps])
            cube([8.0, 2.0, deckel_h + 2 * eps]);
    }
}

if (teil == "unterteil") {
    unterteil();
} else if (teil == "deckel") {
    deckel();
} else if (teil == "faceplate") {
    faceplate();
} else {
    translate([0, -(aussen_d / 2 + 3), 0]) unterteil();
    translate([0,  (aussen_d / 2 + 3), 0]) deckel();
    if (mit_faceplate) translate([-(aussen_d + 4), 0, 0]) faceplate();
}
