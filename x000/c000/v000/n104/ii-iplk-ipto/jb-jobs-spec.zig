const reqs = @import("rq-reqs-make.zig"); pub const name = "ii-iplk-ipto"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.iptoasn.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/as/ip/8.8.8.8", .say = "up" }, .{ .name = "look", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/v1/as/ip/{{1}}" } };
