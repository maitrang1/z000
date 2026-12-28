const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-stat-aler"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "alertkick.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "page", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/status/{{1}}", .say = "up" } };
