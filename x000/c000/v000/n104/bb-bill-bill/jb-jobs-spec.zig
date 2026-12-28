const reqs = @import("rq-reqs-make.zig"); pub const name = "bb-bill-bill"; pub const hint = " - put a BillaBear API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/customer?per_page=1", .say = "up" }, .{ .name = "cust", .meth = .get, .urlz = "https://{{c.host}}/api/v1/customer" }, .{ .name = "subs", .meth = .get, .urlz = "https://{{c.host}}/api/v1/subscription" } };
