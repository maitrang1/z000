const reqs = @import("rq-reqs-make.zig"); pub const name = "bh-bots-hcap"; pub const hint = " - put the hCaptcha secret key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://js.hcaptcha.com/1/api.js", .say = "up" }, .{ .name = "chek", .meth = .post, .help = "tokn", .argn = 1, .urlz = "https://api.hcaptcha.com/siteverify", .body = "secret={{k}}&response={{1}}", .kind = .form } };
