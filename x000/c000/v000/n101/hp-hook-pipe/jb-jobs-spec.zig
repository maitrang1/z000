const reqs = @import("rq-reqs-make.zig"); pub const name = "hp-hook-pipe"; pub const hint = " - put a Pipedream API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.pipedream.com" }, .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/users/me", .say = "up" }, .{ .name = "send", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.hosn}}/", .body = "{{j1}}", .kind = .json, .say = "sent", .live = true }, .{ .name = "evnt", .meth = .get, .help = "srcz", .argn = 1, .urlz = "https://{{c.host}}/v1/sources/{{1}}/event_summaries?limit=10", .pick = "data" } };
