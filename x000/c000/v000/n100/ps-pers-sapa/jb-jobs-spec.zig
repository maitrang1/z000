const reqs = @import("rq-reqs-make.zig"); pub const name = "ps-pers-sapa"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ipip.ori.org/newBigFive5broadKey.htm", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "out.", .argn = 1, .urlz = "https://ipip.ori.org/newBigFive5broadKey.htm", .save = 1 }, .{ .name = "emit", .meth = .emit, .body = "https://icar-project.org\nhttps://www.sapa-project.org\n", .kind = .text } };
