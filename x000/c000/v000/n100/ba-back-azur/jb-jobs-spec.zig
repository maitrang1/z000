const reqs = @import("rq-reqs-make.zig"); pub const name = "ba-back-azur"; pub const hint = " - put the Azure Functions key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-functions-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "runz", .meth = .post, .help = "name json", .argn = 2, .urlz = "https://{{c.host}}/api/{{p1}}", .body = "{{j2}}", .kind = .json, .live = true } };
