const reqs = @import("rq-reqs-make.zig"); pub const name = "pd-push-disc"; pub const hint = " - put webhookid:webhooktoken in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "discord.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/webhooks/{{k1}}/{{k2}}", .say = "up" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/webhooks/{{k1}}/{{k2}}?wait=true", .body = "{\"content\":\"{{1}}\"}", .kind = .json, .pick = "id", .live = true } };
