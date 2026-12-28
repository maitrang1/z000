const reqs = @import("rq-reqs-make.zig"); pub const name = "vm-vuln-mete"; pub const hint = " - put a Meterian API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.meterian.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/accounts/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/reports/projects" } };
