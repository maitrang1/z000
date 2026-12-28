const reqs = @import("rq-reqs-make.zig"); pub const name = "ip-icon-phos"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://cdn.jsdelivr.net/npm/@phosphor-icons/core@2/assets/regular/house.svg", .say = "up" }, .{ .name = "show", .meth = .get, .help = "name", .argn = 1, .urlz = "https://cdn.jsdelivr.net/npm/@phosphor-icons/core@2/assets/regular/{{1}}.svg" }, .{ .name = "getz", .meth = .get, .help = "name out.", .argn = 2, .urlz = "https://cdn.jsdelivr.net/npm/@phosphor-icons/core@2/assets/regular/{{1}}.svg", .save = 2 } };
