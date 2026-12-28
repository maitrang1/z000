const reqs = @import("rq-reqs-make.zig"); pub const name = "ft-file-typs"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "typst\n--version", .kind = .text }, .{ .name = "conv", .meth = .exec, .help = "path out.", .argn = 2, .body = "typst\ncompile\n{{1}}\n{{2}}", .kind = .text, .say = "made", .live = true } };
