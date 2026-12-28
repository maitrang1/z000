const reqs = @import("rq-reqs-make.zig"); pub const name = "nm-noti-magi"; pub const hint = " - put the MagicBell API key and secret as KEY:SECRET in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-MAGICBELL-API-KEY", "{{k1}}" }, .{ "X-MAGICBELL-API-SECRET", "{{k2}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.magicbell.com/broadcasts", .say = "up" }, .{ .name = "send", .meth = .post, .help = "addr titl text", .argn = 3, .urlz = "https://api.magicbell.com/broadcasts", .body = "{\"broadcast\":{\"title\":\"{{2}}\",\"content\":\"{{3}}\",\"recipients\":[{\"email\":\"{{1}}\"}]}}", .kind = .json, .say = "sent", .live = true } };
