const reqs = @import("rq-reqs-make.zig"); pub const name = "la-lowc-anvi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/_/api/{{1}}" }, .{ .name = "send", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.host}}/_/api/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
