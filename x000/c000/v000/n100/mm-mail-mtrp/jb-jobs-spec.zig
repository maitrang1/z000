const reqs = @import("rq-reqs-make.zig"); pub const name = "mm-mail-mtrp"; pub const hint = " - put an API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "mailtrap.io" }, .{ "acct", "" }, .{ "inbx", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "Api-Token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/accounts", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/accounts/{{c.acct}}/inboxes/{{c.inbx}}/messages", .pick = "[].subject" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/accounts/{{c.acct}}/inboxes/{{c.inbx}}/messages/{{1}}/body.txt" } };
