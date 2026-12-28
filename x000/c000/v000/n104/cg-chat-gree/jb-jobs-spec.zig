const reqs = @import("rq-reqs-make.zig"); pub const name = "cg-chat-gree"; pub const hint = " - put the GreenAPI apiTokenInstance in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.green-api.com" }, .{ "inst", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/waInstance{{c.inst}}/getStateInstance/{{k}}", .say = "up" }, .{ .name = "send", .meth = .post, .help = "chat-id text", .argn = 2, .urlz = "https://{{c.host}}/waInstance{{c.inst}}/sendMessage/{{k}}", .body = "{\"chatId\":\"{{1}}\",\"message\":\"{{2}}\"}", .kind = .json, .live = true } };
