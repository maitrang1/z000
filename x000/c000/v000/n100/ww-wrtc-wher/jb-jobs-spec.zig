const reqs = @import("rq-reqs-make.zig"); pub const name = "ww-wrtc-wher"; pub const hint = " - put the Whereby API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.whereby.dev/v1/meetings", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.whereby.dev/v1/meetings/{{1}}" }, .{ .name = "make", .meth = .post, .help = "date", .argn = 1, .urlz = "https://api.whereby.dev/v1/meetings", .body = "{\"endDate\":\"{{1}}\"}", .kind = .json, .pick = "roomUrl", .live = true } };
