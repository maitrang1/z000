const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-cust-cort"; pub const hint = " - put a Corteza access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/healthcheck", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/api/compose/namespace/", .pick = "response.set[].name" }, .{ .name = "mods", .meth = .get, .help = "namespace-id", .argn = 1, .urlz = "https://{{c.hosn}}/api/compose/namespace/{{1}}/module/", .pick = "response.set[].name" } };
