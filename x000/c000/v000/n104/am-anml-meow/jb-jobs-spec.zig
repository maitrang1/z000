const reqs = @import("rq-reqs-make.zig"); pub const name = "am-anml-meow"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "meowfacts.herokuapp.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "fact", .meth = .get, .urlz = "https://{{c.host}}/", .pick = "data" }, .{ .name = "many", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/?count={{1}}", .pick = "data" } };
