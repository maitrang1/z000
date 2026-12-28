const reqs = @import("rq-reqs-make.zig"); pub const name = "rs-rout-stad"; pub const hint = " - put the Stadia Maps API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.stadiamaps.com/tz/lookup/v1?lat=51.5&lng=0&api_key={{k}}", .say = "up" }, .{ .name = "rout", .meth = .post, .help = "latt lonn dlat dlon", .argn = 4, .urlz = "https://api.stadiamaps.com/route/v1?api_key={{k}}", .body = "{\"locations\":[{\"lat\":{{j1}},\"lon\":{{j2}}},{\"lat\":{{j3}},\"lon\":{{j4}}}],\"costing\":\"auto\"}", .kind = .json, .pick = "trip.summary" } };
