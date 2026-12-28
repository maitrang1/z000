const reqs = @import("rq-reqs-make.zig"); pub const name = "um-user-moes"; pub const hint = " - put the collector application id in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.moesif.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Moesif-Application-Id", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "event-json", .argn = 1, .urlz = "https://{{c.host}}/v1/events", .body = "{{j1}}", .kind = .json, .live = true } };
