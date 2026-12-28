const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-stat-puls"; pub const hint = " - put a Pulsetic API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.pulsetic.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/public/status-page", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/public/status-page" }, .{ .name = "mons", .meth = .get, .urlz = "https://{{c.host}}/api/public/monitors" } };
