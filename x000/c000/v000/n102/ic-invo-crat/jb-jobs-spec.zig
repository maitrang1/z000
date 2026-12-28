const reqs = @import("rq-reqs-make.zig"); pub const name = "ic-invo-crat"; pub const hint = " - put the Crater API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/json" }, .{ "company", "1" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/invoices", .pick = "data[]" }, .{ .name = "cust", .meth = .get, .urlz = "https://{{c.host}}/api/v1/customers", .pick = "data[]" } };
