const reqs = @import("rq-reqs-make.zig"); pub const name = "ub-urls-btly"; pub const hint = " - put an access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api-ssl.bitly.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v4/user", .say = "up" }, .{ .name = "make", .meth = .post, .help = "url", .argn = 1, .urlz = "https://{{c.host}}/v4/shorten", .body = "{\"long_url\":\"{{1}}\"}", .kind = .json, .pick = "link", .live = true } };
