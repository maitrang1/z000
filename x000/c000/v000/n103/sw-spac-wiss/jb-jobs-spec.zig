const reqs = @import("rq-reqs-make.zig"); pub const name = "sw-spac-wiss"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.wheretheiss.at" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/satellites", .say = "up" }, .{ .name = "isss", .meth = .get, .urlz = "https://{{c.host}}/v1/satellites/25544" }, .{ .name = "crds", .meth = .get, .help = "lat lon", .argn = 2, .urlz = "https://{{c.host}}/v1/coordinates/{{1}},{{2}}", .pick = "timezone_id" } };
