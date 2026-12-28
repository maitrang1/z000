const reqs = @import("rq-reqs-make.zig"); pub const name = "cw-chat-wita"; pub const hint = " - put a Wit.ai server access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.wit.ai" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/apps?limit=1&v=20240304", .say = "up" }, .{ .name = "askz", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/message?v=20240304&q={{1}}" } };
