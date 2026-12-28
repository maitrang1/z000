const reqs = @import("rq-reqs-make.zig"); pub const name = "fj-font-jsde"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.jsdelivr.com/v1/stats/packages", .say = "up" }, .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://data.jsdelivr.com/v1/packages/npm/@fontsource/{{1}}" }, .{ .name = "getz", .meth = .get, .help = "name out.", .argn = 2, .urlz = "https://cdn.jsdelivr.net/npm/@fontsource/{{1}}/files/{{1}}-latin-400-normal.woff2", .save = 2 } };
