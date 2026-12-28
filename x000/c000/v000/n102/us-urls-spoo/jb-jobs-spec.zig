const reqs = @import("rq-reqs-make.zig"); pub const name = "us-urls-spoo"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://spoo.me/metric", .say = "up" }, .{ .name = "make", .meth = .post, .help = "link", .argn = 1, .urlz = "https://spoo.me/", .body = "url={{1}}", .kind = .form, .pick = "short_url", .live = true } };
