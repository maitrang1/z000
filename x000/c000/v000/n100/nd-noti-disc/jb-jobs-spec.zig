const reqs = @import("rq-reqs-make.zig"); pub const name = "nd-noti-disc"; pub const hint = " - put the webhook path (id/token after /api/webhooks/) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://discord.com/api/webhooks/{{k}}", .say = "up" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://discord.com/api/webhooks/{{k}}", .body = "{\"content\":\"{{1}}\"}", .kind = .json, .say = "sent", .live = true } };
