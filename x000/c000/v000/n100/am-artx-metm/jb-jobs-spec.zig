const reqs = @import("rq-reqs-make.zig"); pub const name = "am-artx-metm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "collectionapi.metmuseum.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/public/collection/v1/departments", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/public/collection/v1/search?q={{1}}", .pick = "objectIDs" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/public/collection/v1/objects/{{1}}" } };
