const reqs = @import("rq-reqs-make.zig"); pub const name = "la-lowc-apex"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "path", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/ords/{{c.path}}/open-api-catalog/", .say = "up" }, .{ .name = "list", .meth = .get, .help = "tabl", .argn = 1, .urlz = "https://{{c.host}}/ords/{{c.path}}/{{p1}}/" }, .{ .name = "getz", .meth = .get, .help = "tabl iden", .argn = 2, .urlz = "https://{{c.host}}/ords/{{c.path}}/{{p1}}/{{2}}" } };
