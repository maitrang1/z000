const reqs = @import("rq-reqs-make.zig"); pub const name = "gy-game-ygop"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "db.ygoprodeck.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v7/checkDBVer.php", .say = "up" }, .{ .name = "card", .meth = .get, .help = "exact-name", .argn = 1, .urlz = "https://{{c.host}}/api/v7/cardinfo.php?name={{1}}", .pick = "data[].desc" }, .{ .name = "find", .meth = .get, .help = "part-of-name", .argn = 1, .urlz = "https://{{c.host}}/api/v7/cardinfo.php?fname={{1}}", .pick = "data[].name" } };
