const reqs = @import("rq-reqs-make.zig"); pub const name = "nn-news-news"; pub const hint = " - put a NewsAPI key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "newsapi.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/top-headlines/sources?country=us", .say = "up" }, .{ .name = "head", .meth = .get, .help = "country", .argn = 1, .urlz = "https://{{c.host}}/v2/top-headlines?country={{1}}", .pick = "articles[].title" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v2/everything?q={{1}}&pageSize=20", .pick = "articles[].title" } };
