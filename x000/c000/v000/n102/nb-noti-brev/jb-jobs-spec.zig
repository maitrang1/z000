const reqs = @import("rq-reqs-make.zig"); pub const name = "nb-noti-brev"; pub const hint = " - put the Brevo API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "from", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.brevo.com/v3/account", .say = "up" }, .{ .name = "send", .meth = .post, .help = "dest subj text", .argn = 3, .urlz = "https://api.brevo.com/v3/smtp/email", .body = "{\"sender\":{\"email\":\"{{c.from}}\"},\"to\":[{\"email\":\"{{1}}\"}],\"subject\":\"{{2}}\",\"textContent\":\"{{3}}\"}", .kind = .json, .pick = "messageId", .live = true } };
