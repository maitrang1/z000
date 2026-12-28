const reqs = @import("rq-reqs-make.zig"); pub const name = "up-user-prop"; pub const hint = " - put a backend integration API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/api/backend/v1/user/query?page_size=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/api/backend/v1/user/query?page_size=20", .pick = "users[].email" } };
