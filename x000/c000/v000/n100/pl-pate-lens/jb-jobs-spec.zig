const reqs = @import("rq-reqs-make.zig"); pub const name = "pl-pate-lens"; pub const hint = " - put a Lens API access token (approval needed) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.lens.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/subscriptions/patent_api/usage", .say = "up" }, .{ .name = "find", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/patent/search", .body = "{\"query\":{\"match\":{\"title\":\"{{1}}\"}},\"size\":10}", .kind = .json } };
