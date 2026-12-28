const reqs = @import("rq-reqs-make.zig"); pub const name = "us-user-seli"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.seline.com" }, .{ "tokn", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/s/e", .body = "{\"token\":\"{{c.tokn}}\",\"name\":\"{{1}}\"}", .kind = .json, .live = true } };
