const reqs = @import("rq-reqs-make.zig"); pub const name = "nm-news-mktx"; pub const hint = " - put a Marketaux token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.marketaux.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/news/all?limit=1&api_token={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/v1/news/all?search={{1}}&language=en&api_token={{k}}", .pick = "data[].title" } };
