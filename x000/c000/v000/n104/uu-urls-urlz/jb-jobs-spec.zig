const reqs = @import("rq-reqs-make.zig"); pub const name = "uu-urls-urlz"; pub const hint = " - put a urlzs API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "urlzs.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/links?limit=1", .say = "up" }, .{ .name = "make", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/api/v1/links", .body = "url={{1}}", .kind = .form, .live = true } };
