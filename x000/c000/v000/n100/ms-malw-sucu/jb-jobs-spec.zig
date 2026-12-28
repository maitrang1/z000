const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-malw-sucu"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "sitecheck.sucuri.net" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v3/?scan=example.com", .say = "up" }, .{ .name = "scan", .meth = .get, .help = "site", .argn = 1, .urlz = "https://{{c.host}}/api/v3/?scan={{1}}" } };
