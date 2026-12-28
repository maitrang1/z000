const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-secr-phas"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "phase\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "phase\nsecrets\nlist", .kind = .text }, .{ .name = "getz", .meth = .exec, .help = "name", .argn = 1, .body = "phase\nsecrets\nget\n{{1}}", .kind = .text } };
