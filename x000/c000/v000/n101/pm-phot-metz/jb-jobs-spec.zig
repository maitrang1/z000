const reqs = @import("rq-reqs-make.zig"); pub const name = "pm-phot-metz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "collectionapi.metmuseum.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/public/collection/v1/departments", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/public/collection/v1/search?hasImages=true&isPublicDomain=true&q={{1}}" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/public/collection/v1/objects/{{1}}" } };
