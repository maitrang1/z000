const reqs = @import("rq-reqs-make.zig"); pub const name = "gm-geoc-mapt"; pub const hint = " - put a MapTiler API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.maptiler.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/geocoding/Hanoi.json?limit=1&key={{k}}", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/geocoding/{{1}}.json?limit=5&key={{k}}" }, .{ .name = "back", .meth = .get, .help = "long lati", .argn = 2, .urlz = "https://{{c.host}}/geocoding/{{1}},{{2}}.json?key={{k}}" } };
