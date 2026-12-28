const reqs = @import("rq-reqs-make.zig"); pub const name = "cw-cont-wagt"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/pages/?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/pages/", .pick = "items[].title" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/v2/pages/{{1}}/" } };
