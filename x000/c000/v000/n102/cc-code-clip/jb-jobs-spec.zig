const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-code-clip"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "cargo\nclippy\n--version", .kind = .text }, .{ .name = "chek", .meth = .exec, .help = "path", .argn = 1, .body = "cargo\nclippy\n--manifest-path\n{{1}}\n--message-format\nshort", .kind = .text } };
