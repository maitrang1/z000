const reqs = @import("rq-reqs-make.zig"); pub const name = "ia-imag-apif"; pub const hint = " - put the Apify API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "actr", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.apify.com/v2/users/me", .say = "up" }, .{ .name = "read", .meth = .post, .help = "json", .argn = 1, .urlz = "https://api.apify.com/v2/acts/{{c.actr}}/run-sync-get-dataset-items", .body = "{{j1}}", .kind = .json, .live = true } };
