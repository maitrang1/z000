const reqs = @import("rq-reqs-make.zig"); pub const name = "rt-rate-turn"; pub const hint = " - put the Turnstile secret key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "challenges.cloudflare.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "chek", .meth = .post, .help = "token", .argn = 1, .urlz = "https://{{c.host}}/turnstile/v0/siteverify", .body = "secret={{k}}&response={{1}}", .kind = .form, .pick = "success" }, .{ .name = "full", .meth = .post, .help = "token addr", .argn = 2, .urlz = "https://{{c.host}}/turnstile/v0/siteverify", .body = "secret={{k}}&response={{1}}&remoteip={{2}}", .kind = .form } };
