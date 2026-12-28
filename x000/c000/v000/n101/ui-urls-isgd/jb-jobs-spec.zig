const reqs = @import("rq-reqs-make.zig"); pub const name = "ui-urls-isgd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "is.gd" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/forward.php?format=json&shorturl=https%3A%2F%2Fis.gd%2Fgoogle", .say = "up" }, .{ .name = "make", .meth = .get, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/create.php?format=simple&url={{1}}", .live = true } };
