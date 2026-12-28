const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-pack-pubd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "pub.dev" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/packages/{{1}}", .pick = "latest.version" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/search?q={{1}}", .pick = "packages[].package" } };
