const reqs = @import("rq-reqs-make.zig"); pub const name = "so-spor-ofbl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "raw.githubusercontent.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/openfootball/football.json/master/README.md", .say = "up" }, .{ .name = "game", .meth = .get, .help = "season code", .argn = 2, .urlz = "https://{{c.host}}/openfootball/football.json/master/{{1}}/{{2}}.json", .pick = "matches" } };
