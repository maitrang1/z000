const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-code-spot"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "spotbugs\n-version", .kind = .text }, .{ .name = "chek", .meth = .exec, .help = "path", .argn = 1, .body = "spotbugs\n-textui\n-effort:max\n{{1}}", .kind = .text } };
