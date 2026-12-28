const reqs = @import("rq-reqs-make.zig"); pub const name = "pz-prox-zupl"; pub const hint = " - put your Zuplo consumer API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/{{p1}}" }, .{ .name = "send", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.host}}/{{p1}}", .body = "{{j2}}", .kind = .json, .live = true } };
