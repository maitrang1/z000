const reqs = @import("rq-reqs-make.zig"); pub const name = "ho-holi-offi"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.officeholidays.com/ics/usa", .say = "up" }, .{ .name = "list", .meth = .get, .help = "ctry", .argn = 1, .urlz = "https://www.officeholidays.com/ics/{{1}}" }, .{ .name = "getz", .meth = .get, .help = "ctry out.", .argn = 2, .urlz = "https://www.officeholidays.com/ics/{{1}}", .save = 2 } };
