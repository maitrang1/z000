const reqs = @import("rq-reqs-make.zig"); pub const name = "ct-chat-tele"; pub const hint = " - put the BotFather token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.telegram.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/bot{{k}}/getMe", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/bot{{k}}/getUpdates", .pick = "result[]" }, .{ .name = "send", .meth = .post, .help = "chat text", .argn = 2, .urlz = "https://{{c.host}}/bot{{k}}/sendMessage", .body = "{\"chat_id\":\"{{1}}\",\"text\":\"{{2}}\"}", .kind = .json, .pick = "result.message_id", .live = true } };
