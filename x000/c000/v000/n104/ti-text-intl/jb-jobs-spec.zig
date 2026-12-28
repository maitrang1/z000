const reqs = @import("rq-reqs-make.zig"); pub const name = "ti-text-intl"; pub const hint = " - put an IntlPull API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.intlpull.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/projects", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/projects" }, .{ .name = "keys", .meth = .get, .help = "proj", .argn = 1, .urlz = "https://{{c.host}}/api/v1/projects/{{1}}/keys" } };
