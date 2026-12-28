const reqs = @import("rq-reqs-make.zig"); pub const name = "adn-anim-data-neko"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "nekos.best" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "pick", .meth = .get, .help = "kind", .argn = 1, .urlz = "https://{{c.host}}/api/v2/{{1}}", .pick = "results[].url" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/v2/search?query={{1}}&type=1" } };
