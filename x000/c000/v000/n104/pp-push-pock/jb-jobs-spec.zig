const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-push-pock"; pub const hint = " - put the Pocket Alert API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.pocketalert.app/v1/devices", .say = "up" }, .{ .name = "send", .meth = .post, .help = "titl text", .argn = 2, .urlz = "https://api.pocketalert.app/v1/messages", .body = "{\"title\":\"{{1}}\",\"message\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
