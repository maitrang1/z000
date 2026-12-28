const reqs = @import("rq-reqs-make.zig"); pub const name = "if-issu-fide"; pub const hint = " - put the Fider API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/posts?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/posts", .pick = "[].title" }, .{ .name = "make", .meth = .post, .help = "titl text", .argn = 2, .urlz = "https://{{c.host}}/api/v1/posts", .body = "{\"title\":\"{{1}}\",\"description\":\"{{2}}\"}", .kind = .json, .pick = "number", .live = true } };
