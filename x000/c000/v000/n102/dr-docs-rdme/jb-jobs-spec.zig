const reqs = @import("rq-reqs-make.zig"); pub const name = "dr-docs-rdme"; pub const hint = " - put the ReadMe API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.readme.com/v2/projects/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.readme.com/v2/branches/stable/categories/guides" }, .{ .name = "getz", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://api.readme.com/v2/branches/stable/guides/{{1}}" } };
