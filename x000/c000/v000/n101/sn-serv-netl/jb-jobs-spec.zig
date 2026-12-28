const reqs = @import("rq-reqs-make.zig"); pub const name = "sn-serv-netl"; pub const hint = " - put the token your function expects in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" }, .{ .name = "call", .meth = .get, .help = "func", .argn = 1, .urlz = "https://{{c.hosn}}/.netlify/functions/{{1}}" }, .{ .name = "send", .meth = .post, .help = "func json", .argn = 2, .urlz = "https://{{c.hosn}}/.netlify/functions/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
