const reqs = @import("rq-reqs-make.zig"); pub const name = "me-mail-elab"; pub const hint = " - put appkey:secretkey of EmailLabs in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.emaillabs.net.pl" }, .{ "smtp", "" }, .{ "from", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/get_emails?limit=1", .say = "up" }, .{ .name = "send", .meth = .post, .help = "to subject text", .argn = 3, .urlz = "https://{{c.host}}/api/new_sendmail", .body = "smtp_account={{c.smtp}}&from={{c.from}}&to%5B{{1}}%5D=&subject={{2}}&text={{3}}", .kind = .form, .live = true } };
