const reqs = @import("rq-reqs-make.zig"); pub const name = "fd-fake-dumm"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://dummyjson.com/test", .say = "up" }, .{ .name = "list", .meth = .get, .help = "kind", .argn = 1, .urlz = "https://dummyjson.com/{{1}}?limit=10" }, .{ .name = "getz", .meth = .get, .help = "kind iden", .argn = 2, .urlz = "https://dummyjson.com/{{1}}/{{2}}" } };
