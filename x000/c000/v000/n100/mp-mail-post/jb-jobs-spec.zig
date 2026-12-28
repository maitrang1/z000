const reqs = @import("rq-reqs-make.zig"); pub const name = "mp-mail-post"; pub const hint = " - put a Postmark server token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.postmarkapp.com" }, .{ "from", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-postmark-server-token", "{{k}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/server", .say = "up" }, .{ .name = "send", .meth = .post, .help = "to subject text", .argn = 3, .urlz = "https://{{c.host}}/email", .body = "{\"From\":\"{{c.from}}\",\"To\":\"{{1}}\",\"Subject\":\"{{2}}\",\"TextBody\":\"{{3}}\"}", .kind = .json, .pick = "MessageID", .live = true } };
