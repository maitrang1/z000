const reqs = @import("rq-reqs-make.zig"); pub const name = "wa-wsok-ably"; pub const hint = " - put the Ably API key (appid.keyid:secret) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://rest.ably.io/time", .say = "up" }, .{ .name = "list", .meth = .get, .help = "chan", .argn = 1, .urlz = "https://rest.ably.io/channels/{{1}}/messages" }, .{ .name = "send", .meth = .post, .help = "chan text", .argn = 2, .urlz = "https://rest.ably.io/channels/{{1}}/messages", .body = "{\"name\":\"msgs\",\"data\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
