const reqs = @import("rq-reqs-make.zig"); pub const name = "mm-medi-magk"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "conv", .meth = .emit, .help = "srcz dest", .argn = 2, .body = "magick \"{{1}}\" \"{{2}}\"\n", .kind = .text }, .{ .name = "size", .meth = .emit, .help = "srcz geom dest", .argn = 3, .body = "magick \"{{1}}\" -resize {{2}} -strip \"{{3}}\"\n", .kind = .text }, .{ .name = "info", .meth = .emit, .help = "srcz", .argn = 1, .body = "magick identify -verbose \"{{1}}\"\n", .kind = .text } };
