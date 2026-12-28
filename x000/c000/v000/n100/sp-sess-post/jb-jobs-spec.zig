const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-sess-post"; pub const hint = " - put a PostHog personal API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "us.posthog.com" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/users/@me/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/projects/{{c.proj}}/session_recordings?limit=20", .pick = "results[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/projects/{{c.proj}}/session_recordings/{{1}}/" } };
