const reqs = @import("rq-reqs-make.zig"); pub const name = "dp-desi-peep"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.dicebear.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/9.x/open-peeps/svg?seed=stat", .say = "up" }, .{ .name = "make", .meth = .get, .help = "seed outf", .argn = 2, .urlz = "https://{{c.host}}/9.x/open-peeps/svg?seed={{1}}", .save = 2 } };
