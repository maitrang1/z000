const reqs = @import("rq-reqs-make.zig"); pub const name = "mm-musi-mixc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.mixcloud.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search/?q={{1}}&type=cloudcast", .pick = "data[].key" }, .{ .name = "user", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/{{1}}/" } };
