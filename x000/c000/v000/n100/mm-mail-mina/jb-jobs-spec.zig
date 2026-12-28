const reqs = @import("rq-reqs-make.zig"); pub const name = "mm-mail-mina"; pub const hint = " - put the Mailinator API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "doma", "public" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.mailinator.com/api/v2/domains", .say = "up" }, .{ .name = "list", .meth = .get, .help = "inbx", .argn = 1, .urlz = "https://api.mailinator.com/api/v2/domains/{{c.doma}}/inboxes/{{1}}", .pick = "msgs[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.mailinator.com/api/v2/domains/{{c.doma}}/messages/{{1}}" } };
