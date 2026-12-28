const reqs = @import("rq-reqs-make.zig"); pub const name = "mrm-mail-recv-msac"; pub const hint = " - put the Mailsac API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "Mailsac-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://mailsac.com/api/me", .say = "up" }, .{ .name = "list", .meth = .get, .help = "mail", .argn = 1, .urlz = "https://mailsac.com/api/addresses/{{1}}/messages" }, .{ .name = "getz", .meth = .get, .help = "mail iden", .argn = 2, .urlz = "https://mailsac.com/api/text/{{1}}/{{2}}" } };
