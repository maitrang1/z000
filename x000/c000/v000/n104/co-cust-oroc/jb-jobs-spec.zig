const reqs = @import("rq-reqs-make.zig"); pub const name = "co-cust-oroc"; pub const hint = " - put an OroCRM OAuth access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/vnd.api+json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/admin/api/users?page[size]=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/admin/api/contacts?page[size]=20" }, .{ .name = "acct", .meth = .get, .urlz = "https://{{c.host}}/admin/api/accounts?page[size]=20" } };
