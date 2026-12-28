const reqs = @import("rq-reqs-make.zig"); pub const name = "ao-airq-opex"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.opensensemap.org/stats", .say = "up" }, .{ .name = "info", .meth = .get, .help = "boxx", .argn = 1, .urlz = "https://api.opensensemap.org/boxes/{{1}}" }, .{ .name = "near", .meth = .get, .help = "lonn latt", .argn = 2, .urlz = "https://api.opensensemap.org/boxes?near={{1}},{{2}}&maxDistance=5000" } };
