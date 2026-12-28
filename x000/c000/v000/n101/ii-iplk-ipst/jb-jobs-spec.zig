const reqs = @import("rq-reqs-make.zig"); pub const name = "ii-iplk-ipst"; pub const hint = " - put an ipstack access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.ipstack.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/check?access_key={{k}}", .say = "up" }, .{ .name = "look", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/{{1}}?access_key={{k}}" } };
