const reqs = @import("rq-reqs-make.zig"); pub const name = "mt-mess-trig"; pub const hint = " - put the Trigger.dev secret key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.trigger.dev/api/v1/runs?page%5Bsize%5D=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.trigger.dev/api/v1/queues", .pick = "data[]" }, .{ .name = "send", .meth = .post, .help = "task json", .argn = 2, .urlz = "https://api.trigger.dev/api/v1/tasks/{{1}}/trigger", .body = "{\"payload\":{{j2}}}", .kind = .json, .pick = "id", .live = true } };
