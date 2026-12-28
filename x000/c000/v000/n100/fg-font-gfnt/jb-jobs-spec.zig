const reqs = @import("rq-reqs-make.zig"); pub const name = "fg-font-gfnt"; pub const hint = " - put a Google API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.googleapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/webfonts/v1/webfonts?sort=popularity&key={{k}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/webfonts/v1/webfonts?sort=popularity&key={{k}}", .pick = "items[].family" }, .{ .name = "getz", .meth = .get, .help = "family", .argn = 1, .urlz = "https://{{c.host}}/webfonts/v1/webfonts?family={{1}}&key={{k}}", .pick = "items[].files" } };
