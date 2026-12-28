const reqs = @import("rq-reqs-make.zig"); pub const name = "qt-quot-type"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "type.fit" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/quotes", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/quotes" }, .{ .name = "down", .meth = .get, .help = "out-json", .argn = 1, .urlz = "https://{{c.host}}/api/quotes", .save = 1 } };
