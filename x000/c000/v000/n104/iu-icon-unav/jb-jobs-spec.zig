const reqs = @import("rq-reqs-make.zig"); pub const name = "iu-icon-unav"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "unavatar.io" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/{{1}}?json" }, .{ .name = "getz", .meth = .get, .help = "name out", .argn = 2, .urlz = "https://{{c.host}}/{{1}}", .save = 2 } };
