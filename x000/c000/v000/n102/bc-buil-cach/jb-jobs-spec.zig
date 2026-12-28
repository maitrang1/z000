const reqs = @import("rq-reqs-make.zig"); pub const name = "bc-buil-cach"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "app.cachix.org" }, .{ "tool", "cachix" }, .{ "cach", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/cache/{{c.cach}}", .say = "up" }, .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/v1/cache/{{1}}" }, .{ .name = "push", .meth = .exec, .help = "store-path", .argn = 1, .body = "{{c.tool}} push {{c.cach}} {{1}}", .live = true } };
