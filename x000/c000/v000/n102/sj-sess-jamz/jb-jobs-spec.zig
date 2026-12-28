const reqs = @import("rq-reqs-make.zig"); pub const name = "sj-sess-jamz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://jam.dev/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://jam.dev/c/{{1}}" }, .{ .name = "emit", .meth = .emit, .help = "iden", .argn = 1, .urlz = "https://jam.dev/c/{{1}}\\n" } };
