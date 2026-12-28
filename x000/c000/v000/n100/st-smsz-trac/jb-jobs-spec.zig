const reqs = @import("rq-reqs-make.zig"); pub const name = "st-smsz-trac"; pub const hint = " - put the gateway token shown in the Traccar SMS Gateway app in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.traccar.org" }, .{ "path", "sms" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.traccar.org/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "numb text", .argn = 2, .urlz = "https://{{c.host}}/{{c.path}}/", .body = "{\"to\":\"{{1}}\",\"message\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
