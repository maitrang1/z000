const reqs = @import("rq-reqs-make.zig"); pub const name = "ma-mail-anon"; pub const hint = " - put an anon.li API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "anon.li" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/alias?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/alias", .pick = "data[].email" }, .{ .name = "drop", .meth = .delete, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/v1/alias/{{1}}", .live = true } };
