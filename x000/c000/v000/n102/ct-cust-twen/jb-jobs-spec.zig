const reqs = @import("rq-reqs-make.zig"); pub const name = "ct-cust-twen"; pub const hint = " - put the Twenty API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/rest/companies?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .help = "kind", .argn = 1, .urlz = "https://{{c.host}}/rest/{{1}}?limit=25" }, .{ .name = "make", .meth = .post, .help = "kind json", .argn = 2, .urlz = "https://{{c.host}}/rest/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
