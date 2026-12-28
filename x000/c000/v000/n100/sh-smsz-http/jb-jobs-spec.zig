const reqs = @import("rq-reqs-make.zig"); pub const name = "sh-smsz-http"; pub const hint = " - put an httpSMS API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.httpsms.com" }, .{ "from", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/phones", .say = "up" }, .{ .name = "send", .meth = .post, .help = "to text", .argn = 2, .urlz = "https://{{c.host}}/v1/messages/send", .body = "{\"from\":\"{{c.from}}\",\"to\":\"{{1}}\",\"content\":\"{{2}}\"}", .kind = .json, .pick = "data.id", .live = true } };
