const reqs = @import("rq-reqs-make.zig"); pub const name = "ai-agen-inng"; pub const hint = " - put the Inngest signing key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "evnt", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.inngest.com/health", .say = "up" }, .{ .name = "list", .meth = .get, .help = "evid", .argn = 1, .urlz = "https://api.inngest.com/v1/events/{{1}}/runs" }, .{ .name = "send", .meth = .post, .help = "name json", .argn = 2, .urlz = "https://inn.gs/e/{{c.evnt}}", .body = "{\"name\":\"{{1}}\",\"data\":{{j2}}}", .kind = .json, .live = true } };
