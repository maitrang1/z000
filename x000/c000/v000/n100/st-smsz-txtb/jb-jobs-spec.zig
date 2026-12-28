const reqs = @import("rq-reqs-make.zig"); pub const name = "st-smsz-txtb"; pub const hint = " - put an API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.textbee.dev" }, .{ "devc", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/gateway/devices", .say = "up" }, .{ .name = "send", .meth = .post, .help = "number text", .argn = 2, .urlz = "https://{{c.host}}/api/v1/gateway/devices/{{c.devc}}/send-sms", .body = "{\"recipients\":[\"{{1}}\"],\"message\":\"{{2}}\"}", .kind = .json, .live = true, .say = "queued" } };
