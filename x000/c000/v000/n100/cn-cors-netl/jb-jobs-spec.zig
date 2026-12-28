const reqs = @import("rq-reqs-make.zig"); pub const name = "cn-cors-netl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "func", "prox" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/.netlify/functions/{{c.func}}?url=https%3A%2F%2Fexample.com", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/.netlify/functions/{{c.func}}?url={{1}}" } };
