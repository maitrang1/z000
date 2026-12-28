const reqs = @import("rq-reqs-make.zig"); pub const name = "vg-vuln-gitg"; pub const hint = " - put a GitGuardian API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.gitguardian.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/health", .say = "up" }, .{ .name = "scan", .meth = .post, .help = "file", .argn = 1, .urlz = "https://{{c.host}}/v1/scan", .body = "{\"filename\":\"file\",\"document\":\"{{t1}}\"}", .kind = .json } };
