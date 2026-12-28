const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-curr-bank"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.bankofcanada.ca/valet/observations/FXUSDCAD/json?recent=1", .say = "up" }, .{ .name = "rate", .meth = .get, .help = "symb", .argn = 1, .urlz = "https://www.bankofcanada.ca/valet/observations/FX{{1}}CAD/json?recent=5", .pick = "observations[]" } };
