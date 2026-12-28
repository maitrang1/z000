const reqs = @import("rq-reqs-make.zig"); pub const name = "st-spac-tlea"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "tle.ivanstanojevic.me" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "user-agent", "z000-cli/1.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/tle?search={{1}}" }, .{ .name = "getz", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/api/tle/{{1}}" } };
