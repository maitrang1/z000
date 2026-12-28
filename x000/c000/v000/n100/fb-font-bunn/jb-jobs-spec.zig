const reqs = @import("rq-reqs-make.zig"); pub const name = "fb-font-bunn"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "fonts.bunny.net" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/list", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/list" }, .{ .name = "getz", .meth = .get, .help = "family", .argn = 1, .urlz = "https://{{c.host}}/css?family={{1}}" } };
