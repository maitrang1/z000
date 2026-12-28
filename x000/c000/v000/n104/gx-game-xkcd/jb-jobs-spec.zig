const reqs = @import("rq-reqs-make.zig"); pub const name = "gx-game-xkcd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "xkcd.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/info.0.json", .say = "up" }, .{ .name = "last", .meth = .get, .urlz = "https://{{c.host}}/info.0.json" }, .{ .name = "getz", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/{{1}}/info.0.json" } };
