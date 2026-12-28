const reqs = @import("rq-reqs-make.zig"); pub const name = "wi-work-inng"; pub const hint = " - put the Inngest event key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "apik", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.inngest.com/health", .say = "up" }, .{ .name = "send", .meth = .post, .help = "name json", .argn = 2, .urlz = "https://inn.gs/e/{{k}}", .body = "{\"name\":\"{{1}}\",\"data\":{{j2}}}", .kind = .json, .live = true } };
