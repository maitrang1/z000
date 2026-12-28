const reqs = @import("rq-reqs-make.zig"); pub const name = "an-auto-noco"; pub const hint = " - put a NocoDB API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.nocodb.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "xc-token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/meta/bases", .say = "up" }, .{ .name = "list", .meth = .get, .help = "base-id", .argn = 1, .urlz = "https://{{c.host}}/api/v2/meta/bases/{{1}}/tables", .pick = "list[].title" }, .{ .name = "rows", .meth = .get, .help = "table-id", .argn = 1, .urlz = "https://{{c.host}}/api/v2/tables/{{1}}/records?limit=25", .pick = "list" } };
