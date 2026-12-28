const reqs = @import("rq-reqs-make.zig"); pub const name = "re-real-elec"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/health", .say = "up" }, .{ .name = "read", .meth = .get, .help = "table", .argn = 1, .urlz = "https://{{c.host}}/v1/shape?table={{1}}&offset=-1" } };
