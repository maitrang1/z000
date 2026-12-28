const reqs = @import("rq-reqs-make.zig"); pub const name = "pk-phot-kabo"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://kaboompics.com/", .say = "up" }, .{ .name = "emit", .meth = .emit, .help = "word", .argn = 1, .urlz = "https://kaboompics.com/gallery?search={{1}}\\n" } };
