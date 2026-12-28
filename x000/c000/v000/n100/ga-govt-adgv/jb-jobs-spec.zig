const reqs = @import("rq-reqs-make.zig"); pub const name = "ga-govt-adgv"; pub const hint = " - put an api.data.gov key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.govinfo.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Api-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/collections", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/collections", .pick = "collections[].collectionCode" }, .{ .name = "newz", .meth = .get, .help = "code since-iso", .argn = 2, .urlz = "https://{{c.host}}/collections/{{1}}/{{2}}?pageSize=20&offsetMark=*", .pick = "packages[].title" } };
