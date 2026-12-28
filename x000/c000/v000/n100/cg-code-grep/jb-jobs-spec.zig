const reqs = @import("rq-reqs-make.zig"); pub const name = "cg-code-grep"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://grep.app/api/search?q=zig", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://grep.app/api/search?q={{1}}", .pick = "hits.hits[]" }, .{ .name = "emit", .meth = .emit, .help = "word", .argn = 1, .urlz = "https://grep.app/search?q={{1}}\\n" } };
