const reqs = @import("rq-reqs-make.zig"); pub const name = "uz-urls-zipl"; pub const hint = " - put the Zipline API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/healthcheck", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/user/urls" }, .{ .name = "make", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/api/user/urls", .body = "{\"destination\":\"{{1}}\"}", .kind = .json, .pick = "url", .live = true } };
