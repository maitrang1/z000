const reqs = @import("rq-reqs-make.zig"); pub const name = "fp-fake-plac"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "placehold.co" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/10x10.png", .say = "up" }, .{ .name = "make", .meth = .get, .help = "size out-file", .argn = 2, .urlz = "https://{{c.host}}/{{1}}.png", .save = 2 } };
