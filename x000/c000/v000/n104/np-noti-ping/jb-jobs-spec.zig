const reqs = @import("rq-reqs-make.zig"); pub const name = "np-noti-ping"; pub const hint = " - put a Pingram API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.pingram.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/logs?limit=1", .say = "up" }, .{ .name = "send", .meth = .post, .help = "type user text", .argn = 3, .urlz = "https://{{c.host}}/send", .body = "{\"type\":\"{{1}}\",\"to\":{\"id\":\"{{2}}\"},\"parameters\":{\"text\":\"{{3}}\"}}", .kind = .json, .say = "sent", .live = true } };
