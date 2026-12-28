const reqs = @import("rq-reqs-make.zig"); pub const name = "fu-file-unos"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "serv", .meth = .emit, .body = "unoserver --interface 127.0.0.1\n", .kind = .text }, .{ .name = "conv", .meth = .emit, .help = "srcz dest", .argn = 2, .body = "unoconvert \"{{1}}\" \"{{2}}\"\n", .kind = .text } };
