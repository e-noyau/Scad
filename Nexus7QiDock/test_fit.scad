// Quick ~11 g tolerance gauge for the captive top slide-in Nongxiang X820 sleeve
// (85.55 x 6.60 mm puck slot + 7.25 mm internal USB-C plug overmold keyway)
// so you can test-slide the real puck + plugged-in USB-C cable before printing the dock.

include <BOSL2/std.scad>
use <nexus7_qi_dock.scad>

$fn = $preview ? 56 : 84;

test_fit_ring();
