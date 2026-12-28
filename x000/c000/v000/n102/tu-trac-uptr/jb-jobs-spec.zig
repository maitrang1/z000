const reqs = @import("rq-reqs-make.zig"); pub const name = "tu-trac-uptr"; pub const hint = " - put the Uptrace user token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.uptrace.dev" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/tracing/{{c.proj}}/spans?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/tracing/{{c.proj}}/spans?limit=20" } };
