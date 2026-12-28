const reqs = @import("rq-reqs-make.zig"); pub const name = "csg-code-sear-ghub"; pub const hint = " - put a GitHub personal access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.github.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/rate_limit", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/search/code?q={{1}}&per_page=20", .pick = "items[].html_url" } };
