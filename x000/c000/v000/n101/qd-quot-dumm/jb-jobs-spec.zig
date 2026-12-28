const reqs = @import("rq-reqs-make.zig"); pub const name = "qd-quot-dumm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dummyjson.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/test", .say = "up" }, .{ .name = "rand", .meth = .get, .urlz = "https://{{c.host}}/quotes/random" }, .{ .name = "list", .meth = .get, .help = "skip", .argn = 1, .urlz = "https://{{c.host}}/quotes?limit=10&skip={{1}}", .pick = "quotes" } };
