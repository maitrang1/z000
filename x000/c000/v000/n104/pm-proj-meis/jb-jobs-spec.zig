const reqs = @import("rq-reqs-make.zig"); pub const name = "pm-proj-meis"; pub const hint = " - put a MeisterTask token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.meistertask.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/persons/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/projects" }, .{ .name = "task", .meth = .get, .help = "proj", .argn = 1, .urlz = "https://{{c.host}}/api/projects/{{1}}/tasks" } };
