const reqs = @import("rq-reqs-make.zig"); pub const name = "up-user-pugz"; pub const hint = " - put the Pug API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "trak", .meth = .post, .help = "name user", .argn = 2, .urlz = "https://{{c.host}}/api/track", .body = "{\"event\":\"{{1}}\",\"user_id\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
