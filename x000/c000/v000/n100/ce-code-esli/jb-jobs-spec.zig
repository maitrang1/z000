const reqs = @import("rq-reqs-make.zig"); pub const name = "ce-code-esli"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "eslint\n--version", .kind = .text }, .{ .name = "chek", .meth = .exec, .help = "path", .argn = 1, .body = "eslint\n--format\njson\n{{1}}", .kind = .text }, .{ .name = "fixz", .meth = .exec, .help = "path", .argn = 1, .body = "eslint\n--fix\n{{1}}", .kind = .text, .say = "fixed", .live = true } };
