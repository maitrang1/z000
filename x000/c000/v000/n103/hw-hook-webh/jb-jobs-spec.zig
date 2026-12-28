const reqs = @import("rq-reqs-make.zig"); pub const name = "hw-hook-webh"; pub const hint = " - put key:secret of Webhook Relay in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "my.webhookrelay.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/buckets", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/buckets", .pick = "[].name" }, .{ .name = "logs", .meth = .get, .urlz = "https://{{c.host}}/v1/logs" } };
