const reqs = @import("rq-reqs-make.zig"); pub const name = "bp-book-poet"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "poetrydb.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "auth", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/author/{{1}}" }, .{ .name = "titl", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/title/{{1}}" }, .{ .name = "rand", .meth = .get, .urlz = "https://{{c.host}}/random" } };
