const reqs = @import("rq-reqs-make.zig"); pub const name = "cr-code-repl"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://replit.com/", .say = "up" }, .{ .name = "page", .meth = .get, .help = "user name", .argn = 2, .urlz = "https://replit.com/@{{1}}/{{2}}" }, .{ .name = "emit", .meth = .emit, .help = "repo", .argn = 1, .urlz = "https://replit.com/github/{{p1}}\\n" } };
