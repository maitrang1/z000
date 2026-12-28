const reqs = @import("rq-reqs-make.zig"); pub const name = "rt-real-trpl"; pub const hint = " - put a Triplit token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .post, .help = "coll", .argn = 1, .urlz = "https://{{c.host}}/fetch", .body = "{\"query\":{\"collectionName\":\"{{1}}\"}}", .kind = .json }, .{ .name = "add", .meth = .post, .help = "coll json", .argn = 2, .urlz = "https://{{c.host}}/insert", .body = "{\"collectionName\":\"{{1}}\",\"entity\":{{j2}}}", .kind = .json, .live = true } };
