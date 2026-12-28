const reqs = @import("rq-reqs-make.zig"); pub const name = "og-open-ghub"; pub const hint = " - put a GitHub token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.github.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/rate_limit", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search/repositories?q={{1}}&per_page=10", .pick = "items[].full_name" }, .{ .name = "repo", .meth = .get, .help = "ownr name", .argn = 2, .urlz = "https://{{c.host}}/repos/{{1}}/{{2}}" } };
