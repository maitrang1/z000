const reqs = @import("rq-reqs-make.zig"); pub const name = "vp-voic-ping"; pub const hint = " - put a Pingram API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.pingram.io" }, .{ "type", "alert" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/logs", .say = "up" }, .{ .name = "call", .meth = .post, .help = "number text", .argn = 2, .urlz = "https://{{c.host}}/send", .body = "{\"type\":\"{{c.type}}\",\"to\":{\"number\":\"{{1}}\"},\"call\":{\"message\":\"{{2}}\"}}", .kind = .json, .live = true } };
