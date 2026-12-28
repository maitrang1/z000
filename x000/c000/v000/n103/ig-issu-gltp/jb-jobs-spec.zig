const reqs = @import("rq-reqs-make.zig"); pub const name = "ig-issu-gltp"; pub const hint = " - put a GlitchTip auth token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/api/0/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/api/0/projects/", .pick = "[].slug" }, .{ .name = "issu", .meth = .get, .help = "org-slug", .argn = 1, .urlz = "https://{{c.hosn}}/api/0/organizations/{{1}}/issues/", .pick = "[].title" } };
