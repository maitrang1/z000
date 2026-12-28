const reqs = @import("rq-reqs-make.zig"); pub const name = "md-mail-duck"; pub const hint = " - put your DuckDuckGo Email Protection access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "quack.duckduckgo.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/email/dashboard", .say = "up" }, .{ .name = "make", .meth = .post, .urlz = "https://{{c.host}}/api/email/addresses", .pick = "address", .live = true } };
