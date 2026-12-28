const reqs = @import("rq-reqs-make.zig"); pub const name = "gp-game-poke"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "pokeapi.co" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/pokemon?limit=1", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/v2/pokemon/{{1}}" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/pokemon?limit=50", .pick = "results[].name" } };
