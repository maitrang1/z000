const reqs = @import("rq-reqs-make.zig"); pub const name = "cp-cont-play"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://labs.play-with-docker.com/", .say = "up" }, .{ .name = "emit", .meth = .emit, .help = "link", .argn = 1, .urlz = "https://labs.play-with-docker.com/?stack={{1}}\\n" } };
