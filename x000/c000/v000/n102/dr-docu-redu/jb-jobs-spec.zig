const reqs = @import("rq-reqs-make.zig"); pub const name = "dr-docu-redu"; pub const hint = " - put the Reducto API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://platform.reducto.ai/version", .say = "up" }, .{ .name = "read", .meth = .post, .help = "link", .argn = 1, .urlz = "https://platform.reducto.ai/parse", .body = "{\"input\":\"{{1}}\"}", .kind = .json } };
