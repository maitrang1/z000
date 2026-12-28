const reqs = @import("rq-reqs-make.zig"); pub const name = "lh-lang-hone"; pub const hint = " - put a Honeycomb API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.honeycomb.io" }, .{ "data", "llm" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-honeycomb-team", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/1/auth", .say = "up" }, .{ .name = "send", .meth = .post, .help = "event-json", .argn = 1, .urlz = "https://{{c.host}}/1/events/{{c.data}}", .body = "{{j1}}", .kind = .json, .live = true } };
