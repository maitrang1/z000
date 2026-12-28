const reqs = @import("rq-reqs-make.zig"); pub const name = "oi-obje-imgi"; pub const hint = " - put an imgix API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.imgix.com" }, .{ "hosw", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/vnd.api+json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/sources", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/sources", .pick = "data[].attributes.name" }, .{ .name = "down", .meth = .get, .help = "path out-file", .argn = 2, .urlz = "https://{{c.hosw}}/{{p1}}", .save = 2 } };
