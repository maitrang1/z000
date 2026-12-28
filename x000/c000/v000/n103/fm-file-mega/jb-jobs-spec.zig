const reqs = @import("rq-reqs-make.zig"); pub const name = "fm-file-mega"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "local-file remote-dir", .argn = 2, .body = "mega-put \"{{1}}\" \"{{2}}\"\nmega-export -a \"{{2}}\"\n", .kind = .text } };
