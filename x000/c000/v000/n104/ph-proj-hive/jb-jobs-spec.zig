const reqs = @import("rq-reqs-make.zig"); pub const name = "ph-proj-hive"; pub const hint = " - put the Hive API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "user", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api_key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://app.hive.com/api/v1/workspaces?user_id={{c.user}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://app.hive.com/api/v1/workspaces?user_id={{c.user}}" }, .{ .name = "acts", .meth = .get, .help = "wksp", .argn = 1, .urlz = "https://app.hive.com/api/v1/workspaces/{{1}}/actions?user_id={{c.user}}" } };
