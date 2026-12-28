const reqs = @import("rq-reqs-make.zig"); pub const name = "rr-remo-real"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "file", .meth = .emit, .help = "host port", .argn = 2, .body = "[Connection]\nHost={{1}}::{{2}}\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "host", .argn = 1, .body = "vncviewer {{1}}\n", .kind = .text } };
