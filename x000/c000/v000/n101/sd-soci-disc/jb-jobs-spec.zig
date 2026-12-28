const reqs = @import("rq-reqs-make.zig"); pub const name = "sd-soci-disc"; pub const hint = " - put the webhook path part \"id/token\" in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "discord.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/webhooks/{{k}}", .say = "up" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/webhooks/{{k}}", .body = "{\"content\":\"{{1}}\",\"allowed_mentions\":{\"parse\":[]}}", .kind = .json, .say = "sent", .live = true } };
