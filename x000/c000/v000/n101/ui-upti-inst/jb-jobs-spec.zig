const reqs = @import("rq-reqs-make.zig"); pub const name = "ui-upti-inst"; pub const hint = " - put an Instatus API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.instatus.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/pages", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/pages" }, .{ .name = "inci", .meth = .get, .help = "page", .argn = 1, .urlz = "https://{{c.host}}/v1/{{1}}/incidents" }, .{ .name = "comp", .meth = .get, .help = "page", .argn = 1, .urlz = "https://{{c.host}}/v2/{{1}}/components" } };
