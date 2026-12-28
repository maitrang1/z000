const reqs = @import("rq-reqs-make.zig"); pub const name = "ch-code-houn"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/repos", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/api/v1/search?repos=*&q={{1}}" } };
