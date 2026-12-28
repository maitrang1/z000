const reqs = @import("rq-reqs-make.zig"); pub const name = "sj-subd-jsor"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://raw.githubusercontent.com/js-org/js.org/master/cnames_active.js", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://raw.githubusercontent.com/js-org/js.org/master/cnames_active.js" }, .{ .name = "emit", .meth = .emit, .help = "name dest", .argn = 2, .urlz = "\"{{1}}\": \"{{2}}\",\\n" } };
