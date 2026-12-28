const reqs = @import("rq-reqs-make.zig"); pub const name = "sb-stat-btst"; pub const hint = " - put an API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "uptime.betterstack.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/status-pages", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/status-pages", .pick = "data[].attributes" }, .{ .name = "moni", .meth = .get, .urlz = "https://{{c.host}}/api/v2/monitors", .pick = "data[].attributes.status" } };
