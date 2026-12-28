const reqs = @import("rq-reqs-make.zig"); pub const name = "fi-frau-ipin"; pub const hint = " - put an IPinfo token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.ipinfo.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/lite/8.8.8.8", .say = "up" }, .{ .name = "look", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/lite/{{1}}" } };
