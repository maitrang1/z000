const reqs = @import("rq-reqs-make.zig"); pub const name = "mi-malw-intz"; pub const hint = " - put an Intezer access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "analyze.intezer.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "hash", .meth = .get, .help = "sha256", .argn = 1, .urlz = "https://{{c.host}}/api/v2-0/files/{{1}}", .pick = "result" } };
