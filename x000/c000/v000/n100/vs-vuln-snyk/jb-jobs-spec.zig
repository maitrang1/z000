const reqs = @import("rq-reqs-make.zig"); pub const name = "vs-vuln-snyk"; pub const hint = " - put a Snyk API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.snyk.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/user/me", .say = "up" }, .{ .name = "test", .meth = .get, .help = "package version", .argn = 2, .urlz = "https://{{c.host}}/v1/test/npm/{{1}}/{{2}}", .live = true } };
