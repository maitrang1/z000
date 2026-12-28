const reqs = @import("rq-reqs-make.zig"); pub const name = "az-apis-zupl"; pub const hint = " - put an API key your Zuplo gateway accepts in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://{{c.hosn}}/{{p1}}" }, .{ .name = "send", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.hosn}}/{{p1}}", .body = "{{j2}}", .kind = .json, .live = true } };
