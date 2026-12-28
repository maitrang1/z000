const reqs = @import("rq-reqs-make.zig"); pub const name = "cp-code-pack"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://packagist.org/statistics.json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://packagist.org/search.json?q={{1}}", .pick = "results[].name" }, .{ .name = "getz", .meth = .get, .help = "vend name", .argn = 2, .urlz = "https://packagist.org/packages/{{1}}/{{2}}.json" } };
