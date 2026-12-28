const reqs = @import("rq-reqs-make.zig"); pub const name = "esb-ecom-shop-bigc"; pub const hint = " - put subdomain:password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.bigcartel.com" }, .{ "acct", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" }, .{ "accept", "application/vnd.api+json" }, .{ "user-agent", "z000-cli/1.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/accounts", .say = "up" }, .{ .name = "prod", .meth = .get, .urlz = "https://{{c.host}}/v1/accounts/{{c.acct}}/products" }, .{ .name = "ordr", .meth = .get, .urlz = "https://{{c.host}}/v1/accounts/{{c.acct}}/orders" } };
