const reqs = @import("rq-reqs-make.zig"); pub const name = "ud-urls-dagd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "da.gd" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/up", .say = "up" }, .{ .name = "make", .meth = .get, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/s?url={{1}}", .live = true }, .{ .name = "look", .meth = .get, .help = "code", .argn = 1, .urlz = "https://{{c.host}}/coshorten/{{1}}" } };
