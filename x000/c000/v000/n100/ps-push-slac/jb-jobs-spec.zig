const reqs = @import("rq-reqs-make.zig"); pub const name = "ps-push-slac"; pub const hint = " - put the Slack webhook path (part after hooks.slack.com/services/) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://slack.com/api/api.test", .say = "up" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://hooks.slack.com/services/{{k}}", .body = "{\"text\":\"{{1}}\"}", .kind = .json, .live = true } };
