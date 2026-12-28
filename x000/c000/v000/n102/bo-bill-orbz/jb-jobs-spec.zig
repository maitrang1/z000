const reqs = @import("rq-reqs-make.zig"); pub const name = "bo-bill-orbz"; pub const hint = " - put the Orb API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.withorb.com/v1/ping", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.withorb.com/v1/subscriptions", .pick = "data[]" }, .{ .name = "cust", .meth = .get, .urlz = "https://api.withorb.com/v1/customers", .pick = "data[]" } };
