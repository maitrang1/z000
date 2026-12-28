const reqs = @import("rq-reqs-make.zig"); pub const name = "uc-user-clic"; pub const hint = " - put the Clicky site key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "site", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.clicky.com/api/stats/4?site_id={{c.site}}&sitekey={{k}}&type=visitors-online&output=json", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "type", .argn = 1, .urlz = "https://api.clicky.com/api/stats/4?site_id={{c.site}}&sitekey={{k}}&type={{1}}&output=json" } };
