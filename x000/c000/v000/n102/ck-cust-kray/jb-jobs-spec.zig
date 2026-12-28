const reqs = @import("rq-reqs-make.zig"); pub const name = "ck-cust-kray"; pub const hint = " - put the Krayin API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/admin/get", .say = "up" }, .{ .name = "lead", .meth = .get, .urlz = "https://{{c.host}}/api/v1/leads", .pick = "data[]" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/contacts/persons", .pick = "data[]" } };
