const reqs = @import("rq-reqs-make.zig"); pub const name = "qz-quot-zenq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "zenquotes.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/today", .say = "up" }, .{ .name = "rand", .meth = .get, .urlz = "https://{{c.host}}/api/random", .pick = "[].q" }, .{ .name = "tday", .meth = .get, .urlz = "https://{{c.host}}/api/today", .pick = "[].q" } };
