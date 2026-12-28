const reqs = @import("rq-reqs-make.zig"); pub const name = "ab-apis-blob"; pub const hint = " - put the Blobr API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "path", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.blobr.io/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/{{p1}}" } };
