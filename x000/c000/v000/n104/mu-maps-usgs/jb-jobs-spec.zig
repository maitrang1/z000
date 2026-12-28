const reqs = @import("rq-reqs-make.zig"); pub const name = "mu-maps-usgs"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://basemap.nationalmap.gov/arcgis/rest/services/USGSTopo/MapServer?f=json", .say = "up" }, .{ .name = "tile", .meth = .get, .help = "zoom rowz coll outp", .argn = 4, .urlz = "https://basemap.nationalmap.gov/arcgis/rest/services/USGSTopo/MapServer/tile/{{1}}/{{2}}/{{3}}", .save = 4 } };
