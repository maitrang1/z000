const reqs = @import("rq-reqs-make.zig"); pub const name = "ww-work-wind"; pub const hint = " - put a Windmill token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.windmill.dev" }, .{ "spac", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/w/{{c.spac}}/users/whoami", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/w/{{c.spac}}/scripts/list", .pick = "[].path" }, .{ .name = "kick", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.host}}/api/w/{{c.spac}}/jobs/run/p/{{p1}}", .body = "{{j2}}", .kind = .json, .live = true } };
