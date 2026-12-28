const reqs = @import("rq-reqs-make.zig"); pub const name = "ce-curr-ecbz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.ecb.europa.eu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/stats/eurofxref/eurofxref-daily.xml", .say = "up" }, .{ .name = "rate", .meth = .get, .urlz = "https://{{c.host}}/stats/eurofxref/eurofxref-daily.xml" }, .{ .name = "hist", .meth = .get, .urlz = "https://{{c.host}}/stats/eurofxref/eurofxref-hist-90d.xml" } };
