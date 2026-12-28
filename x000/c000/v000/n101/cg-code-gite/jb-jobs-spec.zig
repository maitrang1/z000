const reqs = @import("rq-reqs-make.zig"); pub const name = "cg-code-gite"; pub const hint = " - put a Gitea access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/version", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/user/repos?limit=20" }, .{ .name = "make", .meth = .post, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/v1/user/repos", .body = "{\"name\":\"{{1}}\",\"private\":true}", .kind = .json, .pick = "clone_url", .live = true } };
