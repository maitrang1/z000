const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-even-evgr"; pub const hint = " - put the Event Grid topic access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "aeg-sas-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/health", .say = "up" }, .{ .name = "send", .meth = .post, .help = "iden type data-json time", .argn = 4, .urlz = "https://{{c.host}}/api/events?api-version=2018-01-01", .body = "[{\"id\":\"{{1}}\",\"eventType\":\"{{2}}\",\"subject\":\"strm\",\"eventTime\":\"{{4}}\",\"data\":{{j3}},\"dataVersion\":\"1.0\"}]", .kind = .json, .live = true } };
