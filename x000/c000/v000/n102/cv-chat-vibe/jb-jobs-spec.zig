const reqs = @import("rq-reqs-make.zig"); pub const name = "cv-chat-vibe"; pub const hint = " - put the Viber bot auth token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Viber-Auth-Token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://chatapi.viber.com/pa/get_account_info", .body = "{}", .kind = .json, .say = "up" }, .{ .name = "send", .meth = .post, .help = "user text", .argn = 2, .urlz = "https://chatapi.viber.com/pa/send_message", .body = "{\"receiver\":\"{{1}}\",\"type\":\"text\",\"sender\":{\"name\":\"bots\"},\"text\":\"{{2}}\"}", .kind = .json, .pick = "status_message", .live = true } };
