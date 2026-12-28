const reqs = @import("rq-reqs-make.zig"); pub const name = "pk-pack-kd10"; pub const hint = " - put the KD100 API key and customer id as KEY:CUSTOMER in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "API-Key", "{{k1}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.kd100.com/", .say = "up" }, .{ .name = "trak", .meth = .post, .help = "carr code", .argn = 2, .urlz = "https://www.kd100.com/api/v1/tracking/realtime", .body = "{\"carrier_id\":\"{{1}}\",\"tracking_number\":\"{{2}}\"}", .kind = .json, .live = true } };
