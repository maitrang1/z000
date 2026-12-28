const reqs = @import("rq-reqs-make.zig"); pub const name = "ps-push-supr"; pub const hint = " - put a SuprSend workspace API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "hub.suprsend.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "user event", .argn = 2, .urlz = "https://{{c.host}}/event/", .body = "{\"distinct_id\":\"{{1}}\",\"event\":\"{{2}}\",\"properties\":{}}", .kind = .json, .live = true } };
