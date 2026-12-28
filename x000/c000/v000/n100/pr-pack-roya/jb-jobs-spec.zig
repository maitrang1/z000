const reqs = @import("rq-reqs-make.zig"); pub const name = "pr-pack-roya"; pub const hint = " - put the Royal Mail client id and secret as ID:SECRET in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-IBM-Client-Id", "{{k1}}" }, .{ "X-IBM-Client-Secret", "{{k2}}" }, .{ "X-Accept-RMG-Terms", "yes" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.royalmail.net/mailpieces/v2/summary?mailPieceId=090367574000000FE1E1B", .say = "up" }, .{ .name = "trak", .meth = .get, .help = "code", .argn = 1, .urlz = "https://api.royalmail.net/mailpieces/v2/{{1}}/events" } };
