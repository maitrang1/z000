const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-erro-exce"; pub const hint = " - put the Exceptionless API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.exceptionless.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/projects", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/events?limit=20" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/v2/events", .body = "{\"type\":\"log\",\"message\":\"{{1}}\"}", .kind = .json, .say = "sent", .live = true } };
