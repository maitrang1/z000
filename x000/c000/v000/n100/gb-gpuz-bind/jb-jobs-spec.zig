const reqs = @import("rq-reqs-make.zig"); pub const name = "gb-gpuz-bind"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://mybinder.org/health" }, .{ .name = "emit", .meth = .emit, .help = "user repo brch", .argn = 3, .urlz = "https://mybinder.org/v2/gh/{{1}}/{{2}}/{{3}}\\n" }, .{ .name = "boot", .meth = .get, .help = "user repo brch", .argn = 3, .urlz = "https://mybinder.org/build/gh/{{1}}/{{2}}/{{3}}", .live = true } };
