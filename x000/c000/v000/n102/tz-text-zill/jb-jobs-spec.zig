const reqs = @import("rq-reqs-make.zig"); pub const name = "tz-text-zill"; pub const hint = " - put the Zilliz API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "pipe", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/pipelines?projectId={{c.pipe}}", .say = "up" }, .{ .name = "embd", .meth = .post, .help = "pipe text", .argn = 2, .urlz = "https://{{c.host}}/v1/pipelines/{{1}}/run", .body = "{\"data\":{\"text_list\":[\"{{2}}\"]}}", .kind = .json, .pick = "data" } };
