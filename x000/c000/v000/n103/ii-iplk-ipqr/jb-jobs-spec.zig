const reqs = @import("rq-reqs-make.zig"); pub const name = "ii-iplk-ipqr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.ipquery.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "look", .meth = .get, .help = "ip", .argn = 1, .urlz = "https://{{c.host}}/{{1}}", .pick = "location" } };
