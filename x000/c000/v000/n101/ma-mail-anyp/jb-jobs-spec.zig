const reqs = @import("rq-reqs-make.zig"); pub const name = "ma-mail-anyp"; pub const hint = " - put an Anypost API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.anypost.com" }, .{ "from", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/domains", .say = "up" }, .{ .name = "send", .meth = .post, .help = "addr subj text", .argn = 3, .urlz = "https://{{c.host}}/v1/emails", .body = "{\"from\":\"{{c.from}}\",\"to\":[\"{{1}}\"],\"subject\":\"{{2}}\",\"text\":\"{{3}}\"}", .kind = .json, .live = true } };
