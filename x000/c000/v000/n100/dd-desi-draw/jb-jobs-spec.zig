const reqs = @import("rq-reqs-make.zig"); pub const name = "dd-desi-draw"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "drawio\n--version", .kind = .text, .say = "up" }, .{ .name = "pngz", .meth = .exec, .help = "path out.", .argn = 2, .body = "drawio\n-x\n-f\npng\n-o\n{{2}}\n{{1}}", .kind = .text, .say = "made", .live = true }, .{ .name = "svgz", .meth = .exec, .help = "path out.", .argn = 2, .body = "drawio\n-x\n-f\nsvg\n-o\n{{2}}\n{{1}}", .kind = .text, .say = "made", .live = true } };
