const reqs = @import("rq-reqs-make.zig"); pub const name = "dr-data-rudd"; pub const hint = " - put the RudderStack source write key written as KEY: in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/health", .say = "up" }, .{ .name = "send", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.host}}/v1/batch", .body = "{\"batch\":{{j1}}}", .kind = .json, .say = "sent", .live = true } };
