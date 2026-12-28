const reqs = @import("rq-reqs-make.zig"); pub const name = "pl-paym-lemo"; pub const hint = " - put the Lemon Squeezy API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/vnd.api+json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.lemonsqueezy.com/v1/users/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.lemonsqueezy.com/v1/orders", .pick = "data[]" }, .{ .name = "prod", .meth = .get, .urlz = "https://api.lemonsqueezy.com/v1/products", .pick = "data[]" } };
