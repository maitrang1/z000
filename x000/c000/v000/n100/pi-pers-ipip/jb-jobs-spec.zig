const reqs = @import("rq-reqs-make.zig"); pub const name = "pi-pers-ipip"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ipip.ori.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/newBigFive5broadKey.htm", .say = "up" }, .{ .name = "pull", .meth = .get, .help = "out.htm", .argn = 1, .urlz = "https://{{c.host}}/newBigFive5broadKey.htm", .save = 1 } };
