const reqs = @import("rq-reqs-make.zig"); pub const name = "rb-rout-brou"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "brouter.de" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/brouter?lonlats=13.37,52.51%7C13.38,52.52&profile=trekking&alternativeidx=0&format=geojson", .say = "up" }, .{ .name = "rout", .meth = .get, .help = "from-lonlat to-lonlat", .argn = 2, .urlz = "https://{{c.host}}/brouter?lonlats={{1}}%7C{{2}}&profile=trekking&alternativeidx=0&format=geojson" } };
