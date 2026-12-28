const reqs = @import("rq-reqs-make.zig"); pub const name = "go-govt-over"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.overheid.nl/data/api/3/action/status_show", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://data.overheid.nl/data/api/3/action/package_search?q={{1}}&rows=20", .pick = "result.results[].title" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://data.overheid.nl/data/api/3/action/package_show?id={{1}}", .pick = "result" } };
