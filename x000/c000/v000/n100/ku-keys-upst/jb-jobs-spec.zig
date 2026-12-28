const reqs = @import("rq-reqs-make.zig"); pub const name = "ku-keys-upst"; pub const hint = " - put the Upstash REST token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/ping", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/get/{{1}}", .pick = "result" }, .{ .name = "putz", .meth = .post, .help = "name valu", .argn = 2, .urlz = "https://{{c.host}}/", .body = "[\"SET\",\"{{1}}\",\"{{2}}\"]", .kind = .json, .pick = "result", .live = true } };
