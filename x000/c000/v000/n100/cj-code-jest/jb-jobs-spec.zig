const reqs = @import("rq-reqs-make.zig"); pub const name = "cj-code-jest"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "jest\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .help = "path", .argn = 1, .body = "jest\n--listTests\n--rootDir\n{{1}}", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "path", .argn = 1, .body = "jest\n--rootDir\n{{1}}\n--json", .kind = .text, .live = true } };
