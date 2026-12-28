const reqs = @import("rq-reqs-make.zig"); pub const name = "qf-quot-favq"; pub const hint = " - put a FavQs API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "favqs.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token token=\"{{k}}\"" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/qotd", .say = "up" }, .{ .name = "qotd", .meth = .get, .urlz = "https://{{c.host}}/api/qotd", .pick = "quote.body" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/quotes/?filter={{1}}", .pick = "quotes[].body" } };
