const reqs = @import("rq-reqs-make.zig"); pub const name = "rh-remo-hopt"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.hoptodesk.com/", .say = "up" }, .{ .name = "iden", .meth = .exec, .body = "hoptodesk\n--get-id", .kind = .text }, .{ .name = "conn", .meth = .exec, .help = "iden", .argn = 1, .body = "hoptodesk\n--connect\n{{1}}", .kind = .text, .live = true } };
