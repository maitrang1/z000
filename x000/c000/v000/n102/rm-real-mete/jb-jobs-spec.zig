const reqs = @import("rq-reqs-make.zig"); pub const name = "rm-real-mete"; pub const hint = " - put the Metered secret key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/rooms?secretKey={{k}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/rooms?secretKey={{k}}" }, .{ .name = "make", .meth = .post, .help = "room", .argn = 1, .urlz = "https://{{c.host}}/api/v1/room?secretKey={{k}}", .body = "{\"roomName\":\"{{1}}\"}", .kind = .json, .pick = "roomName", .live = true } };
