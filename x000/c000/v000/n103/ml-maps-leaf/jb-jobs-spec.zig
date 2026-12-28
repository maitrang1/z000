const reqs = @import("rq-reqs-make.zig"); pub const name = "ml-maps-leaf"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "page", .meth = .emit, .help = "lat lon", .argn = 2, .body = "<!doctype html><meta charset=\"utf-8\"><link rel=\"stylesheet\" href=\"https://unpkg.com/leaflet@1.9.4/dist/leaflet.css\"><script src=\"https://unpkg.com/leaflet@1.9.4/dist/leaflet.js\"></script><div id=\"mapz\" style=\"height:100vh\"></div><script>const mapz=L.map(\"mapz\").setView([Number(\"{{1}}\"),Number(\"{{2}}\")],13);L.tileLayer(\"https://tile.openstreetmap.org/{z}/{x}/{y}.png\",{attribution:\"OpenStreetMap\"}).addTo(mapz)</script>\n", .kind = .text } };
