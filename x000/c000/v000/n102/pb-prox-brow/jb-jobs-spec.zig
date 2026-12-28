const reqs = @import("rq-reqs-make.zig"); pub const name = "pb-prox-brow"; pub const hint = " - put the Browse AI API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.browse.ai/v2/status", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.browse.ai/v2/robots" }, .{ .name = "runz", .meth = .post, .help = "iden", .argn = 1, .urlz = "https://api.browse.ai/v2/robots/{{1}}/tasks", .body = "{\"inputParameters\":{}}", .kind = .json, .live = true } };
