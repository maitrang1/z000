const reqs = @import("rq-reqs-make.zig"); pub const name = "ds-dyna-ssli"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "name", .meth = .emit, .help = "ipad", .argn = 1, .body = "{{1}}.sslip.io", .kind = .text }, .{ .name = "chek", .meth = .exec, .help = "ipad", .argn = 1, .body = "dig\n+short\n{{1}}.sslip.io", .kind = .text } };
