const reqs = @import("rq-reqs-make.zig"); pub const name = "ih-invo-hive"; pub const hint = " - put apikey: (key then a colon) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/network", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/invs" } };
