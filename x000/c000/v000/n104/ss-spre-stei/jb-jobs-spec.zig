const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spre-stei"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8080" }, .{ "shee", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .help = "shts", .argn = 1, .urlz = "https://{{c.host}}/v1/storages/{{c.shee}}/{{1}}?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .help = "shts", .argn = 1, .urlz = "https://{{c.host}}/v1/storages/{{c.shee}}/{{1}}?limit=50" }, .{ .name = "push", .meth = .post, .help = "shts json", .argn = 2, .urlz = "https://{{c.host}}/v1/storages/{{c.shee}}/{{1}}", .body = "[{{j2}}]", .kind = .json, .live = true } };
