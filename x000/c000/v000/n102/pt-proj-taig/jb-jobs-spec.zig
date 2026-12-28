const reqs = @import("rq-reqs-make.zig"); pub const name = "pt-proj-taig"; pub const hint = " - put a Taiga auth token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.taiga.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/users/me", .pick = "username" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/projects", .pick = "[].name" }, .{ .name = "make", .meth = .post, .help = "proj text", .argn = 2, .urlz = "https://{{c.host}}/api/v1/userstories", .body = "{\"project\":{{j1}},\"subject\":\"{{2}}\"}", .kind = .json, .pick = "ref", .live = true } };
