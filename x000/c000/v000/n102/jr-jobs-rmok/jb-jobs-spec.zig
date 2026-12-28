const reqs = @import("rq-reqs-make.zig"); pub const name = "jr-jobs-rmok"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://remoteok.com/api", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://remoteok.com/api" }, .{ .name = "tagz", .meth = .get, .help = "word", .argn = 1, .urlz = "https://remoteok.com/api?tags={{1}}" } };
