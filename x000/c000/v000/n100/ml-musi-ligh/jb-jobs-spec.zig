const reqs = @import("rq-reqs-make.zig"); pub const name = "ml-musi-ligh"; pub const hint = " - put the token of your Lightning endpoint in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "path", "predict" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/health", .say = "up" }, .{ .name = "make", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/{{c.path}}", .body = "{\"prompt\":\"{{1}}\"}", .kind = .json, .live = true } };
