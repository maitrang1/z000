const reqs = @import("rq-reqs-make.zig"); pub const name = "rs-real-sigr"; pub const hint = " - put the SignalR access key in the secret dir file ke-keys.txt"; pub const sign = @import("sg-sign-make.zig");
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "hubz", "main" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/health", .say = "up" }, .{ .name = "send", .meth = .post, .help = "target text", .argn = 2, .urlz = "https://{{c.host}}/api/v1/hubs/{{c.hubz}}", .body = "{\"target\":\"{{1}}\",\"arguments\":[\"{{2}}\"]}", .kind = .json, .live = true } };
