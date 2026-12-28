const reqs = @import("rq-reqs-make.zig"); pub const name = "vk-vehi-kbaz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.kba.de/DE/Statistik/statistik_node.html", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path out.", .argn = 2, .urlz = "https://www.kba.de/{{p1}}", .save = 2 } };
