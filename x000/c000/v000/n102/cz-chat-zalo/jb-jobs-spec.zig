const reqs = @import("rq-reqs-make.zig"); pub const name = "cz-chat-zalo"; pub const hint = " - put a Zalo OA access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "openapi.zalo.me" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "access_token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2.0/oa/getoa", .say = "up" }, .{ .name = "send", .meth = .post, .help = "user-id text", .argn = 2, .urlz = "https://{{c.host}}/v3.0/oa/message/cs", .body = "{\"recipient\":{\"user_id\":\"{{1}}\"},\"message\":{\"text\":\"{{2}}\"}}", .kind = .json, .live = true } };
