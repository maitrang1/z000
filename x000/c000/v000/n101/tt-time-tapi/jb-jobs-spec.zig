const reqs = @import("rq-reqs-make.zig"); pub const name = "tt-time-tapi"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://timeapi.io/api/timezone/availabletimezones", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "zone", .argn = 1, .urlz = "https://timeapi.io/api/time/current/zone?timeZone={{1}}" }, .{ .name = "crds", .meth = .get, .help = "latt long", .argn = 2, .urlz = "https://timeapi.io/api/timezone/coordinate?latitude={{1}}&longitude={{2}}" } };
