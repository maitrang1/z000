const reqs = @import("rq-reqs-make.zig"); pub const name = "gg-govt-govi"; pub const hint = " - put an api.data.gov key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.govinfo.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/collections", .say = "up" }, .{ .name = "list", .meth = .get, .help = "coll date", .argn = 2, .urlz = "https://{{c.host}}/collections/{{1}}/{{2}}T00:00:00Z?offsetMark=*&pageSize=10" }, .{ .name = "info", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/packages/{{1}}/summary" } };
