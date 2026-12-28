const reqs = @import("rq-reqs-make.zig"); pub const name = "nw-news-wiki"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.wikimedia.org/feed/v1/wikipedia/en/featured/2026/01/01", .say = "up" }, .{ .name = "news", .meth = .get, .help = "year mont dayz", .argn = 3, .urlz = "https://api.wikimedia.org/feed/v1/wikipedia/en/featured/{{1}}/{{2}}/{{3}}", .pick = "news[]" } };
