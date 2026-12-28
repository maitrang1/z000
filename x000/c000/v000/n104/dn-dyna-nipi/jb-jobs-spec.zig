const reqs = @import("rq-reqs-make.zig"); pub const name = "dn-dyna-nipi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "name", .meth = .emit, .help = "addr", .argn = 1, .body = "{{1}}.nip.io\n", .kind = .text }, .{ .name = "chek", .meth = .exec, .help = "addr", .argn = 1, .body = "getent hosts {{1}}.nip.io" } };
