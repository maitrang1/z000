const reqs = @import("rq-reqs-make.zig"); pub const name = "cr-code-radi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "seed.radicle.xyz" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/node", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/repos?show=pinned" }, .{ .name = "getz", .meth = .get, .help = "rid", .argn = 1, .urlz = "https://{{c.host}}/api/v1/repos/{{1}}" } };
