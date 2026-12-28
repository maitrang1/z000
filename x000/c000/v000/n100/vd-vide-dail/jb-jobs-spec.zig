const reqs = @import("rq-reqs-make.zig"); pub const name = "vd-vide-dail"; pub const hint = " - put the Daily API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.daily.co/v1/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.daily.co/v1/rooms", .pick = "data[].url" }, .{ .name = "make", .meth = .post, .help = "name", .argn = 1, .urlz = "https://api.daily.co/v1/rooms", .body = "{\"name\":\"{{1}}\",\"privacy\":\"private\"}", .kind = .json, .pick = "url", .live = true } };
