const reqs = @import("rq-reqs-make.zig"); pub const name = "bm-bill-mete"; pub const hint = " - put the Meteroid API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.meteroid.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/customers", .say = "up" }, .{ .name = "cust", .meth = .get, .urlz = "https://{{c.host}}/api/v1/customers" }, .{ .name = "subs", .meth = .get, .urlz = "https://{{c.host}}/api/v1/subscriptions" }, .{ .name = "plan", .meth = .get, .urlz = "https://{{c.host}}/api/v1/plans" } };
