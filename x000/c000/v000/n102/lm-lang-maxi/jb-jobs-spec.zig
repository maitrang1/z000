const reqs = @import("rq-reqs-make.zig"); pub const name = "lm-lang-maxi"; pub const hint = " - put a Maxim API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.getmaxim.ai" }, .{ "spac", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-maxim-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/log-repositories?workspaceId={{c.spac}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/log-repositories?workspaceId={{c.spac}}", .pick = "data" } };
