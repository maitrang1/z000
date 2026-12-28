const reqs = @import("rq-reqs-make.zig"); pub const name = "th-tunl-hama"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "hamachi", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "hamachi\nlist", .kind = .text }, .{ .name = "join", .meth = .exec, .help = "netw", .argn = 1, .body = "hamachi\njoin\n{{1}}", .kind = .text, .live = true } };
