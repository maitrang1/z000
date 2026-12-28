const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spor-stra"; pub const hint = " - put an OAuth access token with activity:read in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.strava.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v3/athlete", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v3/athlete/activities?per_page=20", .pick = "[].name" } };
