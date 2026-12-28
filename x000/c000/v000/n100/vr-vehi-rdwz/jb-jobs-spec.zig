const reqs = @import("rq-reqs-make.zig"); pub const name = "vr-vehi-rdwz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "opendata.rdw.nl" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/resource/m9d7-ebf2.json?$limit=1", .say = "up" }, .{ .name = "plat", .meth = .get, .help = "plate", .argn = 1, .urlz = "https://{{c.host}}/resource/m9d7-ebf2.json?kenteken={{1}}" }, .{ .name = "fuel", .meth = .get, .help = "plate", .argn = 1, .urlz = "https://{{c.host}}/resource/8ys7-d773.json?kenteken={{1}}" } };
