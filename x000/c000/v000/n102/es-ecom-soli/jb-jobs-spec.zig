const reqs = @import("rq-reqs-make.zig"); pub const name = "es-ecom-soli"; pub const hint = " - put a Solidus user API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/stores", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/products", .pick = "products[].name" }, .{ .name = "ordr", .meth = .get, .urlz = "https://{{c.host}}/api/orders", .pick = "orders[]" } };
