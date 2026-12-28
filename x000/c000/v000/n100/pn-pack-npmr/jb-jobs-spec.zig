const reqs = @import("rq-reqs-make.zig"); pub const name = "pn-pack-npmr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "registry.npmjs.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/-/ping", .say = "up" }, .{ .name = "vers", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/{{p1}}/latest", .pick = "version" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/-/v1/search?size=20&text={{1}}", .pick = "objects[].package.name" } };
