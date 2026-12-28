const reqs = @import("rq-reqs-make.zig"); pub const name = "mm-mail-mlch"; pub const hint = " - put a MailChannels API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.mailchannels.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Api-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "from to subject text", .argn = 4, .urlz = "https://{{c.host}}/tx/v1/send", .body = "{\"personalizations\":[{\"to\":[{\"email\":\"{{2}}\"}]}],\"from\":{\"email\":\"{{1}}\"},\"subject\":\"{{3}}\",\"content\":[{\"type\":\"text/plain\",\"value\":\"{{4}}\"}]}", .kind = .json, .live = true } };
