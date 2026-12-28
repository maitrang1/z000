const reqs = @import("rq-reqs-make.zig"); pub const name = "lt-lowc-tool"; pub const hint = " - put the ToolJet EXTERNAL_API_ACCESS_TOKEN in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/ext/users" }, .{ .name = "work", .meth = .get, .urlz = "https://{{c.host}}/api/ext/workspaces" } };
