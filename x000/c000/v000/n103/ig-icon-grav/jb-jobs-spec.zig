const reqs = @import("rq-reqs-make.zig"); pub const name = "ig-icon-grav"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "gravatar.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/avatar/00000000000000000000000000000000?d=identicon", .say = "up" }, .{ .name = "avat", .meth = .get, .help = "sha256-of-email out-file", .argn = 2, .urlz = "https://{{c.host}}/avatar/{{1}}?s=256&d=identicon", .save = 2 }, .{ .name = "prof", .meth = .get, .help = "sha256-of-email", .argn = 1, .urlz = "https://{{c.host}}/{{1}}.json", .pick = "entry[]" } };
