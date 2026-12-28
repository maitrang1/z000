const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spor-sqgl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.squiggle.com.au" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/?q=teams", .say = "up" }, .{ .name = "team", .meth = .get, .urlz = "https://{{c.host}}/?q=teams", .pick = "teams[].name" }, .{ .name = "game", .meth = .get, .help = "year", .argn = 1, .urlz = "https://{{c.host}}/?q=games;year={{1}}", .pick = "games[]" } };
