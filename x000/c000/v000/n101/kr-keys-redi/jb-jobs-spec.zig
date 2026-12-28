const reqs = @import("rq-reqs-make.zig"); pub const name = "kr-keys-redi"; pub const hint = " - put account:user API keys as one line \"account:secret\" in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.redislabs.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k1}}" }, .{ "x-api-secret-key", "{{k2}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/", .say = "up" }, .{ .name = "subs", .meth = .get, .urlz = "https://{{c.host}}/v1/fixed/subscriptions" }, .{ .name = "list", .meth = .get, .help = "subs", .argn = 1, .urlz = "https://{{c.host}}/v1/fixed/subscriptions/{{1}}/databases" } };
