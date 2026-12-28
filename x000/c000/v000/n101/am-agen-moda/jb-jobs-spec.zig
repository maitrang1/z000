const reqs = @import("rq-reqs-make.zig"); pub const name = "am-agen-moda"; pub const hint = " - put the proxy token of your Modal web endpoint in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "prmt", .argn = 1, .urlz = "https://{{c.hosn}}/", .body = "{\"prompt\":\"{{1}}\"}", .kind = .json, .live = true } };
