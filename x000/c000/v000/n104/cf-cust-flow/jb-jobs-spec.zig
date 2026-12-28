const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-cust-flow"; pub const hint = " - put a Flowlu API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/module/crm/account/list?limit=1&api_key={{k}}", .say = "up" }, .{ .name = "lead", .meth = .get, .urlz = "https://{{c.host}}/api/v1/module/crm/lead/list?api_key={{k}}" }, .{ .name = "acct", .meth = .get, .urlz = "https://{{c.host}}/api/v1/module/crm/account/list?api_key={{k}}" } };
