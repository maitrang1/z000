const reqs = @import("rq-reqs-make.zig"); pub const name = "rz-remo-zoho"; pub const hint = " - put a Zoho OAuth access token (expires in 1h) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "assist.zoho.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Zoho-oauthtoken {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/user", .say = "up" }, .{ .name = "make", .meth = .post, .help = "mail", .argn = 1, .urlz = "https://{{c.host}}/api/v2/session?customer_email={{1}}&type=rs", .live = true } };
