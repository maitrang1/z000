const reqs = @import("rq-reqs-make.zig"); pub const name = "ec-ecom-clay"; pub const hint = " - put a Commerce Layer access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/vnd.api+json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/api/skus?page%5Bsize%5D=1", .say = "up" }, .{ .name = "skus", .meth = .get, .urlz = "https://{{c.hosn}}/api/skus", .pick = "data[].attributes.code" }, .{ .name = "ordr", .meth = .get, .help = "order-id", .argn = 1, .urlz = "https://{{c.hosn}}/api/orders/{{1}}", .pick = "data.attributes" } };
