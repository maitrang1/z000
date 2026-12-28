const reqs = @import("rq-reqs-make.zig"); pub const name = "td-text-dete"; pub const hint = " - put the Detect Language API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ws.detectlanguage.com/v3/account/status", .say = "up" }, .{ .name = "find", .meth = .post, .help = "text", .argn = 1, .urlz = "https://ws.detectlanguage.com/v3/detect", .body = "{\"q\":\"{{1}}\"}", .kind = .json } };
