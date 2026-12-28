const reqs = @import("rq-reqs-make.zig"); pub const name = "ml-medi-libv"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "vips\n--version", .kind = .text, .say = "up" }, .{ .name = "info", .meth = .exec, .help = "path", .argn = 1, .body = "vipsheader\n-a\n{{1}}", .kind = .text }, .{ .name = "thum", .meth = .exec, .help = "path size out.", .argn = 3, .body = "vipsthumbnail\n{{1}}\n--size\n{{2}}\n-o\n{{3}}", .kind = .text, .say = "made", .live = true }, .{ .name = "conv", .meth = .exec, .help = "path out.", .argn = 2, .body = "vips\ncopy\n{{1}}\n{{2}}", .kind = .text, .say = "made", .live = true } };
