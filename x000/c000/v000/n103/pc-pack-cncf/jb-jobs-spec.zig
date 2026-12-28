const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-pack-cncf"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:5000" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/_catalog", .pick = "repositories[]" }, .{ .name = "tags", .meth = .get, .help = "repo", .argn = 1, .urlz = "https://{{c.host}}/v2/{{p1}}/tags/list", .pick = "tags[]" } };
