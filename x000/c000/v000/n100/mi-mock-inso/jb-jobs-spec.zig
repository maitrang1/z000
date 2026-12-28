const reqs = @import("rq-reqs-make.zig"); pub const name = "mi-mock-inso"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "mock.insomnia.rest" }, .{ "mock", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/{{c.mock}}", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/{{c.mock}}/{{p1}}" }, .{ .name = "send", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.host}}/{{c.mock}}/{{p1}}", .body = "{{j2}}", .kind = .json, .live = true } };
