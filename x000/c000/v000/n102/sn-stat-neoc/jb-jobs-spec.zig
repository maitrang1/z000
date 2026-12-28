const reqs = @import("rq-reqs-make.zig"); pub const name = "sn-stat-neoc"; pub const hint = " - put the Neocities API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://neocities.org/api/info", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://neocities.org/api/list", .pick = "files[].path" }, .{ .name = "info", .meth = .get, .help = "site", .argn = 1, .urlz = "https://neocities.org/api/info?sitename={{1}}" } };
