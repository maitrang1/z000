const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-smsz-ping"; pub const hint = " - put a Pingram API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.pingram.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/logs?limit=1", .say = "up" }, .{ .name = "send", .meth = .post, .help = "numb text", .argn = 2, .urlz = "https://{{c.host}}/send", .body = "{\"type\":\"alert\",\"to\":{\"id\":\"{{1}}\",\"number\":\"{{1}}\"},\"sms\":{\"message\":\"{{2}}\"}}", .kind = .json, .say = "sent", .live = true } };
