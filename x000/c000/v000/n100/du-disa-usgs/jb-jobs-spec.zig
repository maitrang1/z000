const reqs = @import("rq-reqs-make.zig"); pub const name = "du-disa-usgs"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "earthquake.usgs.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/fdsnws/event/1/version", .say = "up" }, .{ .name = "list", .meth = .get, .help = "min-magnitude", .argn = 1, .urlz = "https://{{c.host}}/fdsnws/event/1/query?format=geojson&orderby=time&limit=20&minmagnitude={{1}}", .pick = "features[].properties.title" } };
