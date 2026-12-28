const reqs = @import("rq-reqs-make.zig"); pub const name = "ng-news-guar"; pub const hint = " - put a developer API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "content.guardianapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/search?page-size=1&api-key={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}&page-size=20&api-key={{k}}", .pick = "response.results[].webTitle" } };
