const reqs = @import("rq-reqs-make.zig"); pub const name = "ll-lang-lwat"; pub const hint = " - put the LangWatch API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.langwatch.ai" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Auth-Token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/prompts", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/trace/{{1}}" }, .{ .name = "send", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.host}}/api/collector", .body = "{{j1}}", .kind = .json, .live = true } };
