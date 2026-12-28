const reqs = @import("rq-reqs-make.zig"); pub const name = "lm-logs-midd"; pub const hint = " - put the Middleware account key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/v1/logs", .body = "{\"resourceLogs\":[]}", .kind = .json, .say = "up" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/logs", .body = "{\"resourceLogs\":[{\"scopeLogs\":[{\"logRecords\":[{\"body\":{\"stringValue\":\"{{1}}\"}}]}]}]}", .kind = .json, .live = true } };
