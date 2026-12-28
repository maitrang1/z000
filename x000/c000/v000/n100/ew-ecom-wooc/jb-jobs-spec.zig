const reqs = @import("rq-reqs-make.zig"); pub const name = "ew-ecom-wooc"; pub const hint = " - put consumer_key:consumer_secret in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/wp-json/wc/v3/products?per_page=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/wp-json/wc/v3/products?per_page=20", .pick = "[].name" }, .{ .name = "ordr", .meth = .get, .urlz = "https://{{c.hosn}}/wp-json/wc/v3/orders?per_page=20", .pick = "[].id" } };
