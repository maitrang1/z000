const reqs = @import("rq-reqs-make.zig"); pub const name = "if-icon-flue"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.jsdelivr.com/v1/packages/npm/@fluentui/svg-icons", .say = "up" }, .{ .name = "show", .meth = .get, .help = "name", .argn = 1, .urlz = "https://cdn.jsdelivr.net/npm/@fluentui/svg-icons/icons/{{1}}_24_regular.svg" }, .{ .name = "getz", .meth = .get, .help = "name out.", .argn = 2, .urlz = "https://cdn.jsdelivr.net/npm/@fluentui/svg-icons/icons/{{1}}_24_regular.svg", .save = 2 } };
