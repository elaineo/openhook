// Light-string hook with slip-joint socket for 1/2" PVC pipe.
// The socket takes the pole end from below; the hook arm rises from the
// socket and bends over into a J whose opening faces down.
// Units: mm. Print the socket with the pole axis vertical (as shown).

/* [Pipe / socket] */
pipe_od     = 21.3;   // 1/2" PVC nominal OD (0.840")
clearance   = 0.8;    // diametric slip-fit clearance
socket_len  = 40;     // engagement depth
socket_wall = 4;
floor_t     = 4;      // solid stop the pipe end rests on
screw_d     = 3.4;    // set screw clearance (#6 / M3)

/* [Hook] */
wire_r      = 4.5;    // bar radius (9 mm stock)
arm_drop    = 35;     // shank length below socket
bowl_r      = 25;     // centerline radius of the J bend
tip_angle   = 60;     // where the tip ends, degrees
seg         = 4;      // degrees per arc segment

socket_id   = pipe_od + clearance;
socket_od   = socket_id + 2 * socket_wall;

// Centerline in the XZ plane: shank up from the socket, then CW arc over
// the top and down the right side to the tip.
arc_pts = [for (a = [180 : seg : 360 + tip_angle])
             [bowl_r + bowl_r * cos(a), 0, arm_drop - bowl_r * sin(a)]];
path = concat([[0, 0, 0]], [for (p = arc_pts) p]);

module tube(p, r) {
    for (i = [0 : len(p) - 2])
        hull() {
            translate(p[i])     sphere(r);
            translate(p[i + 1]) sphere(r);
        }
}

module socket() {
    difference() {
        translate([0, 0, -socket_len]) cylinder(d = socket_od, h = socket_len);
        translate([0, 0, -socket_len]) cylinder(d = socket_id, h = socket_len - floor_t);
        translate([0, 0, -socket_len + 10])
            rotate([0, 90, 0]) cylinder(d = screw_d, h = 100, center = true);
    }
}

module hook() {
    tube(path, wire_r);
}

union() {
    socket();
    hook();
}
