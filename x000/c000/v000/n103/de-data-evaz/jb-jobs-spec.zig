const reqs = @import("rq-reqs-make.zig"); pub const name = "de-data-evaz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.eva.pingutil.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "veri", .meth = .get, .help = "email", .argn = 1, .urlz = "https://{{c.host}}/email?email={{1}}", .pick = "data" } };
