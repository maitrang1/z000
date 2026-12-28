const reqs = @import("rq-reqs-make.zig"); pub const name = "wu-work-upst"; pub const hint = " - put a QStash token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "qstash.upstash.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/events?count=1", .say = "up" }, .{ .name = "runz", .meth = .post, .help = "link json", .argn = 2, .urlz = "https://{{c.host}}/v2/publish/{{1}}", .body = "{{j2}}", .kind = .json, .pick = "messageId", .live = true }, .{ .name = "logs", .meth = .get, .urlz = "https://{{c.host}}/v2/workflows/events?count=20" } };
