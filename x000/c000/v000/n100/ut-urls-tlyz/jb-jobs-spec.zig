const reqs = @import("rq-reqs-make.zig"); pub const name = "ut-urls-tlyz"; pub const hint = " - put a T.LY API token (paid API plan) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.t.ly/api/v1/link/list", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.t.ly/api/v1/link/list" }, .{ .name = "make", .meth = .post, .help = "link", .argn = 1, .urlz = "https://api.t.ly/api/v1/link/shorten", .body = "{\"long_url\":\"{{1}}\"}", .kind = .json, .pick = "short_url", .live = true } };
