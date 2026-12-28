const reqs = @import("rq-reqs-make.zig"); pub const name = "tl-text-ling"; pub const hint = " - put a Lingo.dev API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "engine.lingo.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/users/me", .say = "up" }, .{ .name = "tran", .meth = .post, .help = "from to text", .argn = 3, .urlz = "https://{{c.host}}/i18n", .body = "{\"locale\":{\"source\":\"{{1}}\",\"target\":\"{{2}}\"},\"data\":{\"text\":\"{{3}}\"}}", .kind = .json, .pick = "data.text", .live = true } };
