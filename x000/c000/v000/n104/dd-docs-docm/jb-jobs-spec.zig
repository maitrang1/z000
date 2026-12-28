const reqs = @import("rq-reqs-make.zig"); pub const name = "dd-docs-docm"; pub const hint = " - put your Docmost authToken in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/health", .say = "up" }, .{ .name = "list", .meth = .post, .urlz = "https://{{c.host}}/api/spaces", .body = "{}", .kind = .json }, .{ .name = "srch", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/search", .body = "{\"query\":\"{{1}}\"}", .kind = .json } };
