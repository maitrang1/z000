const reqs = @import("rq-reqs-make.zig"); pub const name = "cm-cryp-memp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "mempool.space" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/blocks/tip/height", .say = "up" }, .{ .name = "pric", .meth = .get, .urlz = "https://{{c.host}}/api/v1/prices" }, .{ .name = "fees", .meth = .get, .urlz = "https://{{c.host}}/api/v1/fees/recommended" }, .{ .name = "addr", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/api/address/{{1}}" } };
