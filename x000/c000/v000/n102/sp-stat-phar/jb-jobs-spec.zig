const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-stat-phar"; pub const hint = " - put the phare API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.phare.io/uptime/status-pages", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.phare.io/uptime/status-pages", .pick = "data[]" }, .{ .name = "monz", .meth = .get, .urlz = "https://api.phare.io/uptime/monitors", .pick = "data[]" } };
