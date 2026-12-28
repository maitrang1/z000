const reqs = @import("rq-reqs-make.zig"); pub const name = "oo-open-open"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.openstreetmap.org/api/0.6/capabilities.json", .say = "up" }, .{ .name = "node", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.openstreetmap.org/api/0.6/node/{{1}}.json" }, .{ .name = "ways", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.openstreetmap.org/api/0.6/way/{{1}}.json" } };
