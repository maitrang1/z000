const reqs = @import("rq-reqs-make.zig"); pub const name = "gd-game-dnd5"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.dnd5eapi.co" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .help = "kind", .argn = 1, .urlz = "https://{{c.host}}/api/2014/{{1}}", .pick = "results[].index" }, .{ .name = "mons", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/2014/monsters/{{1}}" }, .{ .name = "spel", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/2014/spells/{{1}}" } };
