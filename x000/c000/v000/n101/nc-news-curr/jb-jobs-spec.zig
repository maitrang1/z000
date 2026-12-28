const reqs = @import("rq-reqs-make.zig"); pub const name = "nc-news-curr"; pub const hint = " - put a Currents API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.currentsapi.services" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/available/languages", .say = "up" }, .{ .name = "news", .meth = .get, .help = "lang", .argn = 1, .urlz = "https://{{c.host}}/v1/latest-news?language={{1}}", .pick = "news" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/search?keywords={{1}}", .pick = "news" } };
