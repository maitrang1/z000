const reqs = @import("rq-reqs-make.zig"); pub const name = "wr-webs-read"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "readable\n--version", .kind = .text }, .{ .name = "text", .meth = .exec, .help = "link", .argn = 1, .body = "readable\n{{1}}", .kind = .text } };
