const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-cale-baik"; pub const hint = " - put the Baikal user and password as USER:PASS in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "user", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/dav.php", .say = "up" }, .{ .name = "evnt", .meth = .get, .help = "cale uidx", .argn = 2, .urlz = "https://{{c.host}}/dav.php/calendars/{{c.user}}/{{1}}/{{2}}.ics" } };
