const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-font-fsha"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.fontshare.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/fonts?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/fonts?limit=50" }, .{ .name = "cssz", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/v2/css?f[]={{1}}@400,700&display=swap" } };
