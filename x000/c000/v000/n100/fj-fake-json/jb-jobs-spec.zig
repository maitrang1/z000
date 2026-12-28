const reqs = @import("rq-reqs-make.zig"); pub const name = "fj-fake-json"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "jsonplaceholder.typicode.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/posts/1", .say = "up" }, .{ .name = "list", .meth = .get, .help = "kind", .argn = 1, .urlz = "https://{{c.host}}/{{1}}" }, .{ .name = "getz", .meth = .get, .help = "kind iden", .argn = 2, .urlz = "https://{{c.host}}/{{1}}/{{2}}" } };
