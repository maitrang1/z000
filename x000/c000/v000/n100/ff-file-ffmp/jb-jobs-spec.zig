const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-file-ffmp"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "ffmpeg\n-version", .kind = .text, .say = "up" }, .{ .name = "info", .meth = .exec, .help = "path", .argn = 1, .body = "ffprobe\n-v\nerror\n-show_format\n-show_streams\n-of\njson\n{{1}}", .kind = .text }, .{ .name = "conv", .meth = .exec, .help = "path out.", .argn = 2, .body = "ffmpeg\n-nostdin\n-n\n-i\n{{1}}\n{{2}}", .kind = .text, .say = "made", .live = true } };
