const reqs = @import("rq-reqs-make.zig"); pub const name = "ps-pack-sh24"; pub const hint = " - put the Ship24 API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.ship24.com/public/v1/couriers", .say = "up" }, .{ .name = "trak", .meth = .post, .help = "code", .argn = 1, .urlz = "https://api.ship24.com/public/v1/trackers/track", .body = "{\"trackingNumber\":\"{{1}}\"}", .kind = .json, .pick = "data.trackings[]", .live = true } };
