const reqs = @import("rq-reqs-make.zig"); pub const name = "ce-cdnz-esms"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://esm.sh/status.json", .say = "up" }, .{ .name = "modz", .meth = .get, .help = "pack outp", .argn = 2, .urlz = "https://esm.sh/{{p1}}", .save = 2 } };
