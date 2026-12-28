const reqs = @import("rq-reqs-make.zig"); pub const name = "li-logs-ibmz"; pub const hint = " - put the IBM Cloud IAM bearer token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/logs/v1/singles", .body = "[{\"applicationName\":\"cli\",\"subsystemName\":\"main\",\"severity\":3,\"text\":\"{{1}}\"}]", .kind = .json, .say = "sent", .live = true } };
