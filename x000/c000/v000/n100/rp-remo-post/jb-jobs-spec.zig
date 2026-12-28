const reqs = @import("rq-reqs-make.zig"); pub const name = "rp-remo-post"; pub const hint = " - put the PostHog project API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "us.i.posthog.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/array/{{k}}/config", .say = "up" }, .{ .name = "getz", .meth = .post, .help = "user", .argn = 1, .urlz = "https://{{c.host}}/flags?v=2", .body = "{\"api_key\":\"{{k}}\",\"distinct_id\":\"{{1}}\"}", .kind = .json, .pick = "featureFlagPayloads" } };
