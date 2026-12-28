const reqs = @import("rq-reqs-make.zig"); pub const name = "mm-mock-myjs"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "my-json-server.typicode.com" }, .{ "repo", "typicode/demo" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/{{c.repo}}/db", .say = "up" }, .{ .name = "list", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/{{c.repo}}/{{1}}" }, .{ .name = "getz", .meth = .get, .help = "name iden", .argn = 2, .urlz = "https://{{c.host}}/{{c.repo}}/{{1}}/{{2}}" } };
