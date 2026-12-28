const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-erro-embr"; pub const hint = " - put the Embrace metrics API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.embrace.io/metrics/api/v1/labels", .say = "up" }, .{ .name = "find", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://api.embrace.io/metrics/api/v1/query?query={{1}}", .pick = "data.result[]" } };
