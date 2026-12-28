const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spre-shlb"; pub const hint = " - put email:token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "sheetlabs.com" }, .{ "path", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "getz", .meth = .get, .urlz = "https://{{c.host}}/{{c.path}}" } };
