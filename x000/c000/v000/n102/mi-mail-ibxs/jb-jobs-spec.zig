const reqs = @import("rq-reqs-make.zig"); pub const name = "mi-mail-ibxs"; pub const hint = " - put your RapidAPI key for Inboxes in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-RapidAPI-Key", "{{k}}" }, .{ "X-RapidAPI-Host", "inboxes-com.p.rapidapi.com" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://inboxes-com.p.rapidapi.com/domains", .say = "up" }, .{ .name = "list", .meth = .get, .help = "mail", .argn = 1, .urlz = "https://inboxes-com.p.rapidapi.com/inbox/{{1}}" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://inboxes-com.p.rapidapi.com/message/{{1}}" } };
