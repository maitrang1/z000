const reqs = @import("rq-reqs-make.zig"); pub const name = "rt-remo-team"; pub const hint = " - put a TeamViewer script token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://webapi.teamviewer.com/api/v1/ping", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://webapi.teamviewer.com/api/v1/devices", .pick = "devices[]" } };
