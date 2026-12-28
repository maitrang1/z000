const reqs = @import("rq-reqs-make.zig"); pub const name = "bp-bill-padd"; pub const hint = " - put the Paddle API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "sandbox-api.paddle.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/event-types", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/subscriptions" }, .{ .name = "cust", .meth = .get, .urlz = "https://{{c.host}}/customers" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/subscriptions/{{1}}" } };
