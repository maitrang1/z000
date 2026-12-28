const reqs = @import("rq-reqs-make.zig"); pub const name = "ai-auto-iftt"; pub const hint = " - put the IFTTT Webhooks key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://maker.ifttt.com/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "name text", .argn = 2, .urlz = "https://maker.ifttt.com/trigger/{{1}}/with/key/{{k}}", .body = "{\"value1\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
