const reqs = @import("rq-reqs-make.zig"); pub const name = "mf-malw-file"; pub const hint = " - put a Filescan.io API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.filescan.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/users/me", .say = "up" }, .{ .name = "scan", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/api/scan/url", .body = "url={{1}}", .kind = .form, .pick = "flow_id", .live = true }, .{ .name = "getz", .meth = .get, .help = "flow-id", .argn = 1, .urlz = "https://{{c.host}}/api/scan/{{1}}/report" } };
