const reqs = @import("rq-reqs-make.zig"); pub const name = "nt-noti-tgbt"; pub const hint = " - put the bot token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.telegram.org" }, .{ "chat", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/bot{{k}}/getMe", .say = "up" }, .{ .name = "chat", .meth = .get, .urlz = "https://{{c.host}}/bot{{k}}/getUpdates", .pick = "result" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/bot{{k}}/sendMessage", .body = "{\"chat_id\":\"{{c.chat}}\",\"text\":\"{{1}}\"}", .kind = .json, .pick = "result.message_id", .live = true } };
