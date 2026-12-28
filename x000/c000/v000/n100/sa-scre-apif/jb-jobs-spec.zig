const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-scre-apif"; pub const hint = " - put an ApiFlash access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.apiflash.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/urltoimage/quota?access_key={{k}}", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "site out-file", .argn = 2, .urlz = "https://{{c.host}}/v1/urltoimage?access_key={{k}}&url={{1}}", .save = 2 } };
