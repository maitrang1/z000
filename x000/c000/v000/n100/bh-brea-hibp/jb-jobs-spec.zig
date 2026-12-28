const reqs = @import("rq-reqs-make.zig"); pub const name = "bh-brea-hibp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.pwnedpasswords.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/range/00000", .say = "up" }, .{ .name = "rang", .meth = .get, .help = "prefix5", .argn = 1, .urlz = "https://{{c.host}}/range/{{1}}" } };
