const reqs = @import("rq-reqs-make.zig"); pub const name = "mr-medi-remb"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "rembg\n--version", .kind = .text }, .{ .name = "cutz", .meth = .exec, .help = "imag outp", .argn = 2, .body = "rembg\ni\n{{1}}\n{{2}}", .kind = .text, .say = "saved", .live = true } };
