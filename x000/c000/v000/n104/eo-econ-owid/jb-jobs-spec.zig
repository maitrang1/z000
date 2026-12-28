const reqs = @import("rq-reqs-make.zig"); pub const name = "eo-econ-owid"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ourworldindata.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/grapher/life-expectancy.metadata.json", .say = "up" }, .{ .name = "data", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/grapher/{{1}}.csv?csvType=filtered&country=OWID_WRL" }, .{ .name = "info", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/grapher/{{1}}.metadata.json" } };
