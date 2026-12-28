const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-pers-pers"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://personality.fyi/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://personality.fyi/{{p1}}" }, .{ .name = "emit", .meth = .emit, .body = "https://personality.fyi/\n", .kind = .text } };
