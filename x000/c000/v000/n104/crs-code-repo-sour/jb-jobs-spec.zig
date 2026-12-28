const reqs = @import("rq-reqs-make.zig"); pub const name = "crs-code-repo-sour"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://sourceforge.net/rest/p/sevenzip", .say = "up" }, .{ .name = "info", .meth = .get, .help = "proj", .argn = 1, .urlz = "https://sourceforge.net/rest/p/{{1}}" }, .{ .name = "file", .meth = .get, .help = "proj", .argn = 1, .urlz = "https://sourceforge.net/projects/{{1}}/best_release.json" } };
