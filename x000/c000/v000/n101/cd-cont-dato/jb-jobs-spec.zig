const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-cont-dato"; pub const hint = " - put a DatoCMS read-only API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "graphql.datocms.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/", .body = "{\"query\":\"{ _site { locales } }\"}", .kind = .json, .say = "up" }, .{ .name = "gqlz", .meth = .post, .help = "file", .argn = 1, .urlz = "https://{{c.host}}/", .body = "{\"query\":\"{{t1}}\"}", .kind = .json, .pick = "data" } };
