const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-serv-conv"; pub const hint = " - put a Convex deploy key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Convex {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/version", .say = "up" }, .{ .name = "call", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.host}}/api/action", .body = "{\"path\":\"{{1}}\",\"args\":{{j2}},\"format\":\"json\"}", .kind = .json, .pick = "value", .live = true } };
