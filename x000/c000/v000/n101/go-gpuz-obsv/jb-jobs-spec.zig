const reqs = @import("rq-reqs-make.zig"); pub const name = "go-gpuz-obsv"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.observablehq.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/@d3/bar-chart.js?v=3", .say = "up" }, .{ .name = "code", .meth = .get, .help = "user slug outf", .argn = 3, .urlz = "https://{{c.host}}/@{{1}}/{{2}}.js?v=3", .save = 3 }, .{ .name = "info", .meth = .get, .help = "user slug", .argn = 2, .urlz = "https://{{c.host}}/document/@{{1}}/{{2}}" } };
