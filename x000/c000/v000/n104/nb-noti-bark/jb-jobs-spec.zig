const reqs = @import("rq-reqs-make.zig"); pub const name = "nb-noti-bark"; pub const hint = " - put your Bark device key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.day.app" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/ping", .say = "up" }, .{ .name = "send", .meth = .post, .help = "titl text", .argn = 2, .urlz = "https://{{c.host}}/push", .body = "{\"device_key\":\"{{k}}\",\"title\":\"{{1}}\",\"body\":\"{{2}}\"}", .kind = .json, .live = true } };
