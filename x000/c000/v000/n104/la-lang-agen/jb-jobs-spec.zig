const reqs = @import("rq-reqs-make.zig"); pub const name = "la-lang-agen"; pub const hint = " - put the Agenta API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "cloud.agenta.ai" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "ApiKey {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/apps" } };
