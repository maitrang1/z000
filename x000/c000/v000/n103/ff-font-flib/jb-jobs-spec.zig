const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-font-flib"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "fontlibrary.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/en", .say = "up" }, .{ .name = "css", .meth = .get, .help = "family", .argn = 1, .urlz = "https://{{c.host}}/face/{{1}}" } };
