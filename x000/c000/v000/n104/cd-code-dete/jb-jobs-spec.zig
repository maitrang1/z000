const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-code-dete"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "detekt\n--version", .kind = .text }, .{ .name = "chek", .meth = .exec, .help = "fold", .argn = 1, .body = "detekt\n--input\n{{1}}", .kind = .text } };
