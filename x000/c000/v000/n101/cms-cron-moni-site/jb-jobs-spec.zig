const reqs = @import("rq-reqs-make.zig"); pub const name = "cms-cron-moni-site"; pub const hint = " - put a Zoho OAuth access token for Site24x7 in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.site24x7.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Zoho-oauthtoken {{k}}" }, .{ "accept", "application/json; version=2.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/monitors", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/current_status" }, .{ .name = "ping", .meth = .get, .help = "name", .argn = 1, .urlz = "https://plus.site24x7.com/hb/{{1}}", .say = "sent", .live = true } };
