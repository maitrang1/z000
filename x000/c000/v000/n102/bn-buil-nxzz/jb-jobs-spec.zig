const reqs = @import("rq-reqs-make.zig"); pub const name = "bn-buil-nxzz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "nx\n--version", .kind = .text }, .{ .name = "show", .meth = .exec, .body = "nx\nshow\nprojects", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "targ", .argn = 1, .body = "nx\nrun-many\n-t\n{{1}}", .kind = .text, .live = true } };
