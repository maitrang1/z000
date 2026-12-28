const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-scie-sage"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "sage\n--version", .kind = .text }, .{ .name = "calc", .meth = .exec, .help = "expr", .argn = 1, .body = "sage\n-c\nprint({{1}})", .kind = .text } };
