const reqs = @import("rq-reqs-make.zig"); pub const name = "ck-cale-koal"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "user", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://koalendar.com/", .say = "up" }, .{ .name = "page", .meth = .get, .urlz = "https://koalendar.com/u/{{c.user}}" }, .{ .name = "emit", .meth = .emit, .help = "slug", .argn = 1, .urlz = "https://koalendar.com/e/{{1}}\\n" } };
