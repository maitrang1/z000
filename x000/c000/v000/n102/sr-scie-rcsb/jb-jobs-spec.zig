const reqs = @import("rq-reqs-make.zig"); pub const name = "sr-scie-rcsb"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.rcsb.org/rest/v1/core/entry/4HHB", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://data.rcsb.org/rest/v1/core/entry/{{1}}" }, .{ .name = "file", .meth = .get, .help = "iden out.", .argn = 2, .urlz = "https://files.rcsb.org/download/{{1}}.pdb", .save = 2 } };
