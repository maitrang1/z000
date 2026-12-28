const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-cryp-blkc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.blockchair.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/stats", .say = "up" }, .{ .name = "coin", .meth = .get, .help = "chain", .argn = 1, .urlz = "https://{{c.host}}/{{1}}/stats", .pick = "data" }, .{ .name = "addr", .meth = .get, .help = "chain addr", .argn = 2, .urlz = "https://{{c.host}}/{{1}}/dashboards/address/{{2}}", .pick = "data" } };
