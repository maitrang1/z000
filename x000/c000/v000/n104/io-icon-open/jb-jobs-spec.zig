const reqs = @import("rq-reqs-make.zig"); pub const name = "io-icon-open"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cdn.jsdelivr.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/npm/openmoji@latest/color/svg/1F600.svg", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "code outf", .argn = 2, .urlz = "https://{{c.host}}/npm/openmoji@latest/color/svg/{{1}}.svg", .save = 2 }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/npm/openmoji@latest/data/openmoji.json" } };
