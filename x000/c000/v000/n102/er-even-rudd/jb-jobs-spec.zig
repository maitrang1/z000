const reqs = @import("rq-reqs-make.zig"); pub const name = "er-even-rudd"; pub const hint = " - put the RudderStack source write key written as KEY: in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/health", .say = "up" }, .{ .name = "send", .meth = .post, .help = "user name", .argn = 2, .urlz = "https://{{c.host}}/v1/track", .body = "{\"userId\":\"{{1}}\",\"event\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
