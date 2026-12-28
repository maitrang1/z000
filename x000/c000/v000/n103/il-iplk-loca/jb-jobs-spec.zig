const reqs = @import("rq-reqs-make.zig"); pub const name = "il-iplk-loca"; pub const hint = " - put an IP2Location LITE download token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.ip2location.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/download-info", .say = "up" }, .{ .name = "down", .meth = .get, .help = "code out-zip", .argn = 2, .urlz = "https://{{c.host}}/download?token={{k}}&file={{1}}", .save = 2 } };
