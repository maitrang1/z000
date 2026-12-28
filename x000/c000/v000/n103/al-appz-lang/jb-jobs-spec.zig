const reqs = @import("rq-reqs-make.zig"); pub const name = "al-appz-lang"; pub const hint = " - put publickey:secretkey of Langfuse in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "cloud.langfuse.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/public/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/public/traces?limit=20", .pick = "data[].name" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/public/traces/{{1}}" } };
