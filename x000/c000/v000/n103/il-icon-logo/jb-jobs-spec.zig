const reqs = @import("rq-reqs-make.zig"); pub const name = "il-icon-logo"; pub const hint = " - put a Logo.dev publishable token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "img.logo.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/example.com?token={{k}}", .say = "up" }, .{ .name = "down", .meth = .get, .help = "domain out-file", .argn = 2, .urlz = "https://{{c.host}}/{{1}}?token={{k}}", .save = 2 } };
