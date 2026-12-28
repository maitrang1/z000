const reqs = @import("rq-reqs-make.zig"); pub const name = "be-back-ebas"; pub const hint = " - put an 8base API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.8base.com" }, .{ "work", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/{{c.work}}", .body = "{\"query\":\"{__typename}\"}", .kind = .json, .say = "up" }, .{ .name = "gqlz", .meth = .post, .help = "file", .argn = 1, .urlz = "https://{{c.host}}/{{c.work}}", .body = "{\"query\":\"{{t1}}\"}", .kind = .json, .pick = "data", .live = true } };
