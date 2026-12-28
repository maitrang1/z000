const reqs = @import("rq-reqs-make.zig"); pub const name = "cn-cale-next"; pub const hint = " - put user:app-password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "user", "" }, .{ "calz", "personal" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/status.php", .say = "up" }, .{ .name = "dump", .meth = .get, .help = "file", .argn = 1, .urlz = "https://{{c.host}}/remote.php/dav/calendars/{{c.user}}/{{c.calz}}/?export", .save = 1 } };
