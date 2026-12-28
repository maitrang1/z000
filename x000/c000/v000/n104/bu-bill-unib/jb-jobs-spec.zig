const reqs = @import("rq-reqs-make.zig"); pub const name = "bu-bill-unib"; pub const hint = " - put a UniBee merchant API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8088" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/merchant/plan/list?count=1", .say = "up" }, .{ .name = "plan", .meth = .get, .urlz = "https://{{c.host}}/merchant/plan/list" }, .{ .name = "subs", .meth = .get, .urlz = "https://{{c.host}}/merchant/subscription/list" } };
