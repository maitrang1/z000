const reqs = @import("rq-reqs-make.zig"); pub const name = "mf-mail-flat"; pub const hint = " - put the FlatInbox API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://flatinbox.com/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.flatinbox.com/v1/messages" } };
