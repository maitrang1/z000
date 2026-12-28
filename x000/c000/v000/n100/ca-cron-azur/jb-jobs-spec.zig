const reqs = @import("rq-reqs-make.zig"); pub const name = "ca-cron-azur"; pub const hint = " - put the Function App master key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-functions-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/admin/host/status", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/admin/functions", .pick = "[].name" }, .{ .name = "kick", .meth = .post, .help = "func", .argn = 1, .urlz = "https://{{c.host}}/admin/functions/{{1}}", .body = "{\"input\":\"\"}", .kind = .json, .live = true } };
