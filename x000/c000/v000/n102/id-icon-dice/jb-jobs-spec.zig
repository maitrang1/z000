const reqs = @import("rq-reqs-make.zig"); pub const name = "id-icon-dice"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.dicebear.com/9.x/identicon/svg?seed=ok", .say = "up" }, .{ .name = "show", .meth = .get, .help = "styl seed", .argn = 2, .urlz = "https://api.dicebear.com/9.x/{{1}}/svg?seed={{2}}" }, .{ .name = "getz", .meth = .get, .help = "styl seed out.", .argn = 3, .urlz = "https://api.dicebear.com/9.x/{{1}}/png?seed={{2}}", .save = 3 } };
