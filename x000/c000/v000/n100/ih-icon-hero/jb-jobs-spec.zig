const reqs = @import("rq-reqs-make.zig"); pub const name = "ih-icon-hero"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "raw.githubusercontent.com" }, .{ "bran", "master" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/tailwindlabs/heroicons/{{c.bran}}/optimized/24/outline/bell.svg", .say = "up" }, .{ .name = "line", .meth = .get, .help = "name out-file", .argn = 2, .urlz = "https://{{c.host}}/tailwindlabs/heroicons/{{c.bran}}/optimized/24/outline/{{1}}.svg", .save = 2 }, .{ .name = "fill", .meth = .get, .help = "name out-file", .argn = 2, .urlz = "https://{{c.host}}/tailwindlabs/heroicons/{{c.bran}}/optimized/24/solid/{{1}}.svg", .save = 2 } };
