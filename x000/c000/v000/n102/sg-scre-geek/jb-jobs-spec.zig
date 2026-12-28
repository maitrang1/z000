const reqs = @import("rq-reqs-make.zig"); pub const name = "sg-scre-geek"; pub const hint = " - put the Geekflare API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.geekflare.com/", .say = "up" }, .{ .name = "shot", .meth = .post, .help = "link", .argn = 1, .urlz = "https://api.geekflare.com/screenshot", .body = "{\"url\":\"{{1}}\"}", .kind = .json, .pick = "data" } };
