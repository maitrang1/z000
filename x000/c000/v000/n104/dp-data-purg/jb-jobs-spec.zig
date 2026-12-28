const reqs = @import("rq-reqs-make.zig"); pub const name = "dp-data-purg"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.purgomalum.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/service/containsprofanity?text=hello", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/service/containsprofanity?text={{1}}" }, .{ .name = "mask", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/service/plain?text={{1}}" } };
