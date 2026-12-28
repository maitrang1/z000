const reqs = @import("rq-reqs-make.zig"); pub const name = "uu-upti-uobs"; pub const hint = " - put the UptimeObserver API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.uptimeobserver.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/monitors", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/monitors" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/v1/monitors/{{1}}" } };
