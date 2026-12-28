const reqs = @import("rq-reqs-make.zig"); pub const name = "dm-docs-mdbo"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "mdbook\n--version", .kind = .text }, .{ .name = "make", .meth = .exec, .help = "path", .argn = 1, .body = "mdbook\ninit\n{{1}}\n--force", .kind = .text, .say = "made", .live = true }, .{ .name = "buil", .meth = .exec, .help = "path", .argn = 1, .body = "mdbook\nbuild\n{{1}}", .kind = .text, .say = "built", .live = true } };
