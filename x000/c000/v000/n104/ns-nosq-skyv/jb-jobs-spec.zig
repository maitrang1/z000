const reqs = @import("rq-reqs-make.zig"); pub const name = "ns-nosq-skyv"; pub const hint = " - put the Skyvia endpoint user and password as USER:PASS in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "epid", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://connect.skyvia.com/{{c.epid}}", .say = "up" }, .{ .name = "read", .meth = .get, .help = "tabl", .argn = 1, .urlz = "https://connect.skyvia.com/{{c.epid}}/{{1}}" } };
