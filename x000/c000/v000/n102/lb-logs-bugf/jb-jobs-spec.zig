const reqs = @import("rq-reqs-make.zig"); pub const name = "lb-logs-bugf"; pub const hint = " - put a Bugfender API access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "dashboard.bugfender.com" }, .{ "appz", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/app/{{c.appz}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/app/{{c.appz}}/devices/paginated" }, .{ .name = "logz", .meth = .get, .urlz = "https://{{c.host}}/api/app/{{c.appz}}/logs/paginated" } };
