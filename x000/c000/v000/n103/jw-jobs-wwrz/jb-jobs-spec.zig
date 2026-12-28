const reqs = @import("rq-reqs-make.zig"); pub const name = "jw-jobs-wwrz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "weworkremotely.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/remote-jobs.rss", .say = "up" }, .{ .name = "feed", .meth = .get, .urlz = "https://{{c.host}}/remote-jobs.rss" }, .{ .name = "catz", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/categories/{{1}}.rss" } };
