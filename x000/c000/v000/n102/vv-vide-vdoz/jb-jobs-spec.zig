const reqs = @import("rq-reqs-make.zig"); pub const name = "vv-vide-vdoz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://vdo.ninja/", .say = "up" }, .{ .name = "push", .meth = .emit, .help = "iden", .argn = 1, .urlz = "https://vdo.ninja/?push={{1}}\\n" }, .{ .name = "view", .meth = .emit, .help = "iden", .argn = 1, .urlz = "https://vdo.ninja/?view={{1}}\\n" } };
