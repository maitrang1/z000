const reqs = @import("rq-reqs-make.zig"); pub const name = "ii-iplk-ipap"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ipapi.co" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/8.8.8.8/json/", .say = "up" }, .{ .name = "find", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/{{1}}/json/" }, .{ .name = "selfz", .meth = .get, .urlz = "https://{{c.host}}/json/" } };
