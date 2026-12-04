// LilyGo CAN + RS485 ESP32 project case — two-piece: drop-in box + lid.
//
// Board: 94 x 35 mm PCB, 11.3 mm overall module height.
// Terminal blocks:
//   Left end  (X=0 wall): two blocks, each 12.3 mm wide, 9 mm gap between them.
//   Right end (X=max wall): one 9 mm wide block.
// USB-C port on one long edge; cutout sized for most cable overmolds.
// PCB has no mount holes — drops into the cutout, retained by the lid.

/* [Part] */
// all = assembled preview; box/gps-box/gps-filler/lid = printable 3D parts;
// alignment-2d = 1:1 top-down paper template exported to PDF.
part = "box"; // [all, box, gps-box, gps-filler, lid, alignment-2d]

$fa = 2;
$fs = 0.3;

/* [Board] */
pcb_x       = 94;
pcb_y       = 35;
pcb_t       = 1.6;
pcb_margin  = 0.5;    // cavity clearance to PCB long edges / short ends

// Terminal blocks. Left end: two blocks centered on PCB width.
// Right end: one block offset toward the USB-C long edge (NOT centered).
left_tb_w             = 12.3;
left_tb_gap           = 9.0;
right_tb_w            = 9.0;
right_tb_top_margin   = 1.0;    // gap between right terminal and USB-C long edge
tb_h                  = 10.0;   // height above PCB top (overall stack = 11.3)
tb_clear              = 0.0;    // clearance each side of terminal in its wall slot

// USB-C on the long edge that also hosts the right-end power terminal. From the
// drawing the port sits ~45 mm from one PCB end and ~35.7 mm from the other;
// its centre is therefore (45+35.7)/2 = 40.35 mm from the right end of the PCB.
usbc_offset_from_right = 40.35;
usbc_cut_w             = 15;    // wide enough for most USB-C overmolded plugs
usbc_cut_h             = 9;     // tall enough for most USB-C overmolded plugs
usbc_cut_z0            = 0.6;   // bottom of cutout, above the floor plane

/* [SD card access] */
// Rectangular cutout through the floor so the microSD card on the PCB
// underside can be accessed without opening the case. Centred in Y;
// offset in X toward the left end (the two-terminal side) of the PCB.
sd_hole_w       = 40;      // X dimension of cutout
sd_hole_d       = 25;      // Y dimension of cutout
sd_hole_x_from_left = 35;  // centre X, measured from the left end of the PCB

/* [Shell] */
wall_t    = 3;
floor_t   = 3;
lid_t     = 6;        // thick enough for M4 counterbore + ~1.5 mm cap
cavity_z  = 13;       // interior height: 1.6 PCB + ~10 term + ~1.4 clearance
boss_od   = 10;       // square corner post side length (sized for M4 insert)
boss_clear = 1.0;     // gap between boss and PCB side (also sets slot clearance)

/* [GPS module (fits into gps-box)] */
gps_pcb_x        = 24.7;   // GPS PCB width
gps_pcb_y        = 45.0;   // GPS PCB length (antenna extends off this edge)
gps_pcb_t        = 7.5;    // full PCB stack thickness (board + tallest components)
gps_antenna_d    = 12;   // cylindrical antenna diameter (hole size)
gps_margin       = 0.5;    // clearance around PCB footprint in the pocket
gps_pad_in       = 2.0;    // corner support-pad size at the pass-through hole
gps_edge_clear   = 1.5;    // distance from PCB antenna-edge to interior +Y wall

/* [GPS box] */
gps_box_z        = 22;     // total slab thickness (mostly solid)
gps_wire_hole_d  = 25;     // round wire pass-through hole in the floor
gps_channel_w    = 5;      // top-face wire channel width
gps_channel_d    = 5;      // top-face wire channel depth

/* [GPS filler block] */
gps_filler_x     = 19.9;   // filler cube X
gps_filler_y     = 24.6;   // filler cube Y

/* [M4 heat-set inserts + socket cap screws] */
m4_insert_d     = 5.7;
m4_insert_depth = 9.0;
m4_clear_d      = 4.5;
m4_head_d       = 7.5;
m4_head_depth   = 4.5;

// --- Derived ---
cavity_x = pcb_x + 2*pcb_margin;                      // 95
cavity_y = pcb_y + 2*(boss_clear + boss_od);          // 35 + 17.2 = 52.2
ext_x    = cavity_x + 2*wall_t;                       // 101
ext_y    = cavity_y + 2*wall_t;                       // 58.2
ext_z    = cavity_z + floor_t;                        // 16

// PCB centered in cavity (corners rest on the floor, bosses flank it in Y)
pcb_x0 = pcb_margin;                                  // 0.5
pcb_y0 = boss_clear + boss_od;                        // 8.6

// Boss corners (two signs give the four cavity corners)
function boss_corners() = [
    [0,        0       ],
    [cavity_x, 0       ],
    [0,        cavity_y],
    [cavity_x, cavity_y],
];
function boss_signs() = [[1,1],[-1,1],[1,-1],[-1,-1]];

// M3 insert centre: one boss_od/2 in from each inside wall of a corner
function insert_positions() = [
    [boss_od/2,            boss_od/2           ],
    [cavity_x - boss_od/2, boss_od/2           ],
    [boss_od/2,            cavity_y - boss_od/2],
    [cavity_x - boss_od/2, cavity_y - boss_od/2],
];

// Terminal slots — Y ranges in cavity coordinates
// Left end: 12.3 + 9 + 12.3 = 33.6 mm. Centered on PCB width → 0.7 mm margin.
left_tb_margin = (pcb_y - 2*left_tb_w - left_tb_gap) / 2;   // 0.7
function left_tb_y_ranges() = [
    [pcb_y0 + left_tb_margin,
     pcb_y0 + left_tb_margin + left_tb_w],
    [pcb_y0 + left_tb_margin + left_tb_w + left_tb_gap,
     pcb_y0 + left_tb_margin + 2*left_tb_w + left_tb_gap],
];
// Right-end power terminal: offset to the USB-C side (Y = cavity_y edge),
// with right_tb_top_margin between the terminal and the PCB top edge.
right_tb_y0 = pcb_y0 + pcb_y - right_tb_w - right_tb_top_margin;

// Terminal slot Z range — open all the way to the wall top so the PCB (with
// its terminal blocks pre-mounted) drops straight down into the cavity.
tb_slot_z0 = pcb_t - 0.6;   // 1.0 — a hair below PCB top for pin clearance
tb_slot_z1 = cavity_z + 1;  // through the top edge of the end wall

// USB-C cutout centre, in cavity X
usbc_x_center = pcb_x0 + (pcb_x - usbc_offset_from_right);  // 54.15

// SD-card cutout centre, in cavity coordinates. X offset from the PCB's left
// end; Y centred on the cavity so the hole sits under the PCB regardless of
// terminal-block layout.
sd_hole_cx = pcb_x0 + sd_hole_x_from_left;
sd_hole_cy = cavity_y / 2;

// GPS placement inside the gps-box. The slab is X-Y matched to the lilygo box
// footprint. Pocket opens on the top face; PCB rests on the pocket floor.
// PCB bottom sits at the pocket floor; antenna hole Z-centre is the pocket's
// own Z mid-point (pocket spans pocket floor → box top), so the hole lines
// up with the visible cutout rather than the full slab's mid-height.
gps_pcb_z0    = (gps_box_z - gps_pcb_t) / 2;     // pocket floor (7.25)
gps_pcb_z1    = gps_pcb_z0 + gps_pcb_t;          // PCB top when seated
gps_antenna_z = (gps_pcb_z0 + gps_box_z) / 2;    // Z-centre of the PCB pocket

// Pocket XY: snug around the PCB, centred in Y, pushed to the +X short end so
// the antenna exits through the +X wall (the short end of the box).
// PCB's 24 mm (antenna-direction) dimension maps to the cavity X axis; its
// 22.7 mm dimension maps to the cavity Y axis.
gps_pocket_x  = gps_pcb_y + 2*gps_margin;
gps_pocket_y  = gps_pcb_x + 2*gps_margin;
gps_pocket_x1 = cavity_x - gps_edge_clear;
gps_pocket_x0 = gps_pocket_x1 - gps_pocket_x;
gps_pocket_y0 = (cavity_y - gps_pocket_y) / 2;

// Antenna hole centres: Y-aligned with pocket centre; Z at gps_antenna_z
gps_antenna_cy = gps_pocket_y0 + gps_pocket_y / 2;

// Wire hole centre: moved to the opposite (-X) short end, mirroring the
// pocket's offset from the +X wall; centred in Y.
gps_wire_cx = gps_edge_clear + gps_wire_hole_d / 2;
gps_wire_cy = cavity_y / 2;

// --- Invariants ---
assert(ext_x <= 256 && ext_y <= 256, "footprint must fit on the 256 mm bed");
assert(tb_slot_z0 < cavity_z, "terminal slot bottom above the wall top");
assert(usbc_cut_z0 + usbc_cut_h <= cavity_z, "USB-C cutout top exceeds cavity height");
assert(boss_od/2 + m4_insert_d/2 + 1.0 <= boss_od,
    "boss wall around insert too thin — increase boss_od");
assert(m4_insert_depth < cavity_z, "insert pocket deeper than cavity");
// Terminal slots must sit entirely within their end wall's Y extent
for (yr = left_tb_y_ranges())
    assert(yr[0] - tb_clear > boss_od && yr[1] + tb_clear < cavity_y - boss_od,
        "left terminal slot overlaps a corner boss");
assert(right_tb_y0 - tb_clear > boss_od &&
       right_tb_y0 + right_tb_w + tb_clear < cavity_y - boss_od,
    "right terminal slot overlaps a corner boss");
// USB-C cutout must sit between the two front-wall bosses
assert(usbc_x_center - usbc_cut_w/2 > boss_od &&
       usbc_x_center + usbc_cut_w/2 < cavity_x - boss_od,
    "USB-C cutout overlaps a corner boss");
// SD-card cutout must sit under the PCB footprint (so the card slot is
// actually above the hole, not off the edge of the board).
assert(sd_hole_cx - sd_hole_w/2 >= pcb_x0 &&
       sd_hole_cx + sd_hole_w/2 <= pcb_x0 + pcb_x,
    "SD-card cutout extends past the PCB in X");
assert(sd_hole_cy - sd_hole_d/2 >= pcb_y0 &&
       sd_hole_cy + sd_hole_d/2 <= pcb_y0 + pcb_y,
    "SD-card cutout extends past the PCB in Y");

module box() {
    difference() {
        union() {
            // Outer shell with the open-top cavity carved out
            difference() {
                translate([-wall_t, -wall_t, -floor_t])
                    cube([ext_x, ext_y, ext_z]);
                translate([0, 0, 0])
                    cube([cavity_x, cavity_y, cavity_z + 1]);
            }
            // Corner bosses: square posts in the cavity corners, flush with wall top
            for (i = [0:3]) {
                c = boss_corners()[i];
                s = boss_signs()[i];
                translate([c[0], c[1], 0])
                    scale([s[0], s[1], 1])
                        cube([boss_od, boss_od, cavity_z]);
            }
        }
        // Left-end terminal slots (two)
        for (yr = left_tb_y_ranges())
            translate([-wall_t - 1, yr[0] - tb_clear, tb_slot_z0])
                cube([wall_t + 2,
                      (yr[1] - yr[0]) + 2*tb_clear,
                      tb_slot_z1 - tb_slot_z0]);
        // Right-end terminal slot
        translate([cavity_x - 1, right_tb_y0 - tb_clear, tb_slot_z0])
            cube([wall_t + 2,
                  right_tb_w + 2*tb_clear,
                  tb_slot_z1 - tb_slot_z0]);
        // USB-C relief on the back (Y = cavity_y) wall — same side as the
        // right-end power terminal.
        translate([usbc_x_center - usbc_cut_w/2, cavity_y - 1, usbc_cut_z0])
            cube([usbc_cut_w, wall_t + 2, usbc_cut_h]);
        // M4 heat-set insert pockets at the top of each boss
        for (p = insert_positions())
            translate([p[0], p[1], cavity_z - m4_insert_depth])
                cylinder(h = m4_insert_depth + 0.01, d = m4_insert_d);
        // SD-card access cutout through the floor
        translate([sd_hole_cx - sd_hole_w/2,
                   sd_hole_cy - sd_hole_d/2,
                   -floor_t - 1])
            cube([sd_hole_w, sd_hole_d, floor_t + 2]);
    }
}

// Intermediate box that sandwiches between the lilygo box and the lid, holding
// the GPS module. External footprint matches the lilygo box so screws line up;
// the M4 screws from the lid pass clean through the gps-box corner bosses and
// thread into the lilygo-box heat-set inserts below.
module gps_box() {
    difference() {
        // Solid slab, same XY footprint as the lilygo box so screws line up
        translate([-wall_t, -wall_t, 0])
            cube([ext_x, ext_y, gps_box_z]);
        // GPS PCB pocket — opens on the top face; PCB drops in from above and
        // rests on the pocket floor at Z = gps_pcb_z0
        translate([gps_pocket_x0, gps_pocket_y0, gps_pcb_z0])
            cube([gps_pocket_x, gps_pocket_y, gps_box_z - gps_pcb_z0 + 1]);
        // Round wire pass-through — all the way through the slab so wires can
        // run from the lilygo box below up past the gps-box lid.
        translate([gps_wire_cx, gps_wire_cy, -1])
            cylinder(h = gps_box_z + 2, d = gps_wire_hole_d);
        // Antenna hole through the +X short-end wall, Z-centred on the PCB
        translate([gps_pocket_x1 - 1, gps_antenna_cy, gps_antenna_z])
            rotate([0, 90, 0])
                cylinder(h = cavity_x - gps_pocket_x1 + wall_t + 2,
                         d = gps_antenna_d);
        // M4 screw clearance holes — long M4 screws pass straight through
        // from the lid, through this slab, and thread into the lilygo-box
        // heat-set inserts below.
        for (p = insert_positions())
            translate([p[0], p[1], -1])
                cylinder(h = gps_box_z + 2, d = m4_clear_d);
        // Top-face wire channel linking the wire hole to the GPS pocket.
        // 5 x 5 mm groove cut into the top face, centred in Y; overlaps the
        // pocket by 1 mm so the two cutouts merge cleanly with no sliver wall.
        translate([gps_wire_cx,
                   cavity_y/2 - gps_channel_w/2,
                   gps_box_z - gps_channel_d])
            cube([(gps_pocket_x0 + 1) - gps_wire_cx,
                  gps_channel_w,
                  gps_channel_d + 1]);
    }
}

// Solid cube that fills the empty space left in the GPS pocket after the
// module is seated. Z depth matches the pocket depth (pocket floor → box top).
module gps_filler() {
    cube([gps_filler_x, gps_filler_y, gps_box_z - gps_pcb_z0]);
}

module lid() {
    difference() {
        translate([-wall_t, -wall_t, 0])
            cube([ext_x, ext_y, lid_t]);
        for (p = insert_positions()) {
            // Through-hole clearance for the M4 screw shank
            translate([p[0], p[1], -1])
                cylinder(h = lid_t + 2, d = m4_clear_d);
            // Counterbore for the socket cap head, opening on the top face
            translate([p[0], p[1], lid_t - m4_head_depth])
                cylinder(h = m4_head_depth + 1, d = m4_head_d);
        }
    }
}

module assembly() {
    color("Tan") box();
    color("LightGray") translate([0, 0, cavity_z + 0.1]) lid();
}

module alignment_2d() {
    line_w   = 0.3;
    dash_len = 2.0;
    dash_gap = 2.0;
    cal_mm   = 10;

    // Outer box footprint (solid outline)
    difference() {
        translate([-wall_t, -wall_t]) square([ext_x, ext_y]);
        translate([-wall_t + line_w, -wall_t + line_w])
            square([ext_x - 2*line_w, ext_y - 2*line_w]);
    }
    // Cavity outline (solid)
    difference() {
        square([cavity_x, cavity_y]);
        translate([line_w, line_w])
            square([cavity_x - 2*line_w, cavity_y - 2*line_w]);
    }
    // PCB outline (dashed) — the actual board footprint
    translate([pcb_x0, pcb_y0]) {
        nx = floor(pcb_x / (dash_len + dash_gap));
        ny = floor(pcb_y / (dash_len + dash_gap));
        for (i = [0 : nx - 1]) {
            translate([i*(dash_len + dash_gap), 0])
                square([dash_len, line_w]);
            translate([i*(dash_len + dash_gap), pcb_y - line_w])
                square([dash_len, line_w]);
        }
        for (i = [0 : ny - 1]) {
            translate([0, i*(dash_len + dash_gap)])
                square([line_w, dash_len]);
            translate([pcb_x - line_w, i*(dash_len + dash_gap)])
                square([line_w, dash_len]);
        }
    }
    // Terminal slot outlines (left end — two slots)
    for (yr = left_tb_y_ranges()) {
        sw = (yr[1] - yr[0]) + 2*tb_clear;
        translate([-wall_t, yr[0] - tb_clear]) difference() {
            square([wall_t, sw]);
            translate([line_w, line_w])
                square([wall_t - line_w, sw - 2*line_w]);
        }
    }
    // Right-end power terminal slot outline
    translate([cavity_x, right_tb_y0 - tb_clear]) difference() {
        square([wall_t, right_tb_w + 2*tb_clear]);
        translate([0, line_w])
            square([wall_t - line_w, right_tb_w + 2*tb_clear - 2*line_w]);
    }
    // SD-card cutout outline on the floor (solid rectangle, inside the cavity)
    translate([sd_hole_cx - sd_hole_w/2, sd_hole_cy - sd_hole_d/2])
        difference() {
            square([sd_hole_w, sd_hole_d]);
            translate([line_w, line_w])
                square([sd_hole_w - 2*line_w, sd_hole_d - 2*line_w]);
        }
    // USB-C cutout outline on the back wall
    translate([usbc_x_center - usbc_cut_w/2, cavity_y]) difference() {
        square([usbc_cut_w, wall_t]);
        translate([line_w, 0])
            square([usbc_cut_w - 2*line_w, wall_t - line_w]);
    }
    // Corner-boss footprints and M3 insert centres
    for (i = [0 : 3]) {
        c = boss_corners()[i];
        s = boss_signs()[i];
        translate(c) scale([s[0], s[1]]) difference() {
            square([boss_od, boss_od]);
            translate([line_w, line_w])
                square([boss_od - 2*line_w, boss_od - 2*line_w]);
        }
    }
    for (p = insert_positions()) {
        translate(p) difference() {
            circle(d = m4_insert_d);
            circle(d = m4_insert_d - 2*line_w);
        }
        translate(p) square([m4_insert_d + 3, line_w], center = true);
        translate(p) square([line_w, m4_insert_d + 3], center = true);
    }
    // Calibration square + instructions, placed just below the footprint
    translate([-wall_t, -wall_t - cal_mm - 4]) {
        difference() {
            square([cal_mm, cal_mm]);
            translate([line_w, line_w])
                square([cal_mm - 2*line_w, cal_mm - 2*line_w]);
        }
        translate([cal_mm + 3, 1])
            text("Print at 100% — square must measure 10 mm",
                 size = 3, font = "Liberation Sans");
    }
}

if      (part == "all")          assembly();
else if (part == "box")          box();
else if (part == "gps-box")      gps_box();
else if (part == "gps-filler")   gps_filler();
else if (part == "lid")          lid();
else if (part == "alignment-2d") alignment_2d();
