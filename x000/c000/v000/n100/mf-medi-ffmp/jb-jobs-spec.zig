const reqs = @import("rq-reqs-make.zig"); pub const name = "mf-medi-ffmp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "ffmpeg" }, .{ "prob", "ffprobe" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} -version" }, .{ .name = "info", .meth = .exec, .help = "in-file", .argn = 1, .body = "{{c.prob}} -v error -show_format -show_streams {{1}}" }, .{ .name = "conv", .meth = .exec, .help = "in-file out-file", .argn = 2, .body = "{{c.tool}} -n -i {{1}} {{2}}", .live = true }, .{ .name = "shot", .meth = .exec, .help = "in-file time out-file", .argn = 3, .body = "{{c.tool}} -n -ss {{2}} -i {{1}} -frames:v 1 {{3}}", .live = true } };
