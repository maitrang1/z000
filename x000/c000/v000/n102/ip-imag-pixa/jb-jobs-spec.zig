const reqs = @import("rq-reqs-make.zig"); pub const name = "ip-imag-pixa"; pub const hint = " - put the vendor API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "gateway.pixazo.ai" }, .{ "path", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/{{c.path}}", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/{{p1}}" }, .{ .name = "send", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.host}}/{{c.path}}", .body = "{{j1}}", .kind = .json, .live = true } };
