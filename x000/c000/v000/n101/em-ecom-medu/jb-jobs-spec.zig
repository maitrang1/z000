const reqs = @import("rq-reqs-make.zig"); pub const name = "em-ecom-medu"; pub const hint = " - put a Medusa admin API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:9000" }, .{ "pubk", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "x-publishable-api-key", "{{c.pubk}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/store/products?limit=20" }, .{ .name = "ordr", .meth = .get, .urlz = "https://{{c.host}}/admin/orders?limit=20" } };
