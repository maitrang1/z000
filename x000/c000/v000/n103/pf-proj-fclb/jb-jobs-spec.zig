const reqs = @import("rq-reqs-make.zig"); pub const name = "pf-proj-fclb"; pub const hint = " - put a Focalboard session token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "x-requested-with", "XMLHttpRequest" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/api/v2/users/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/api/v2/teams/0/boards", .pick = "[].title" }, .{ .name = "card", .meth = .get, .help = "board-id", .argn = 1, .urlz = "https://{{c.hosn}}/api/v2/boards/{{1}}/cards", .pick = "[].title" } };
