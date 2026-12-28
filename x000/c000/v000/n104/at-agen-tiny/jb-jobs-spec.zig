const reqs = @import("rq-reqs-make.zig"); pub const name = "at-agen-tiny"; pub const hint = " - put a Tinyfish API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.search.tinyfish.ai" }, .{ "host2", "api.fetch.tinyfish.ai" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/?query={{1}}" }, .{ .name = "page", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host2}}/", .body = "{\"urls\":[\"{{1}}\"]}", .kind = .json } };
