const reqs = @import("rq-reqs-make.zig"); pub const name = "nr-news-rssh"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "rsshub.app" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/healthz", .say = "up" }, .{ .name = "feed", .meth = .get, .help = "rout", .argn = 1, .urlz = "https://{{c.host}}/{{p1}}" } };
