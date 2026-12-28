const reqs = @import("rq-reqs-make.zig"); pub const name = "fr-fake-rand"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "randomuser.me" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/1.4/?results=1&inc=nat", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "count", .argn = 1, .urlz = "https://{{c.host}}/api/1.4/?results={{1}}", .pick = "results" }, .{ .name = "mail", .meth = .get, .help = "count", .argn = 1, .urlz = "https://{{c.host}}/api/1.4/?results={{1}}&inc=email", .pick = "results[].email" } };
