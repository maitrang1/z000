const reqs = @import("rq-reqs-make.zig"); pub const name = "wt-webs-tavi"; pub const hint = " - put a Tavily API key (tvly-...) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.tavily.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/usage", .say = "up" }, .{ .name = "srch", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search", .body = "{\"query\":\"{{1}}\",\"max_results\":5}", .kind = .json } };
