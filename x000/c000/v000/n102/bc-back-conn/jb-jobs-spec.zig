const reqs = @import("rq-reqs-make.zig"); pub const name = "bc-back-conn"; pub const hint = " - put the ConnectyCube session token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.connectycube.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "CB-Token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/session", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/chat/Dialog" }, .{ .name = "user", .meth = .get, .urlz = "https://{{c.host}}/users/me" } };
