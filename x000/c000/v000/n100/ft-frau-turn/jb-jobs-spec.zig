const reqs = @import("rq-reqs-make.zig"); pub const name = "ft-frau-turn"; pub const hint = " - put the Turnstile secret key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "challenges.cloudflare.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "veri", .meth = .post, .help = "token", .argn = 1, .urlz = "https://{{c.host}}/turnstile/v0/siteverify", .body = "secret={{k}}&response={{1}}", .kind = .form } };
