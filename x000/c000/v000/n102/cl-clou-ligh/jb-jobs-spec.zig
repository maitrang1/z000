const reqs = @import("rq-reqs-make.zig"); pub const name = "cl-clou-ligh"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "lightning\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "lightning\nlist\nstudios", .kind = .text }, .{ .name = "boot", .meth = .exec, .help = "name", .argn = 1, .body = "lightning\nstart\nstudio\n--name\n{{1}}", .kind = .text, .live = true }, .{ .name = "stop", .meth = .exec, .help = "name", .argn = 1, .body = "lightning\nstop\nstudio\n--name\n{{1}}", .kind = .text, .live = true } };
