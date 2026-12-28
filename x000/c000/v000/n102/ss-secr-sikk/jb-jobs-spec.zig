const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-secr-sikk"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "sikkerkey\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "sikkerkey\nlist", .kind = .text }, .{ .name = "getz", .meth = .exec, .help = "name", .argn = 1, .body = "sikkerkey\nget\n{{1}}", .kind = .text } };
