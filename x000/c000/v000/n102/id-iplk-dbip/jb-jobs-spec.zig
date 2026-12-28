const reqs = @import("rq-reqs-make.zig"); pub const name = "id-iplk-dbip"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.db-ip.com/v2/free/1.1.1.1", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://api.db-ip.com/v2/free/{{1}}" }, .{ .name = "self", .meth = .get, .urlz = "https://api.db-ip.com/v2/free/self" } };
