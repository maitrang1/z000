const reqs = @import("rq-reqs-make.zig"); pub const name = "nr-news-redd"; pub const hint = " - put a Reddit OAuth access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "oauth.reddit.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/me", .say = "up" }, .{ .name = "news", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/r/{{1}}/new?limit=10", .pick = "data.children[].data.title" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}&limit=10", .pick = "data.children[].data.title" } };
