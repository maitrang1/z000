const reqs = @import("rq-reqs-make.zig"); pub const name = "ur-urls-rebr"; pub const hint = " - put a Rebrandly API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.rebrandly.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/account", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/links?limit=20", .pick = "[].shortUrl" }, .{ .name = "make", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/v1/links", .body = "{\"destination\":\"{{1}}\"}", .kind = .json, .pick = "shortUrl", .live = true } };
