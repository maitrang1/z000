const reqs = @import("rq-reqs-make.zig"); pub const name = "du-desi-undr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "srch", .meth = .emit, .help = "word", .argn = 1, .body = "https://undraw.co/search/{{1}}\n", .kind = .text }, .{ .name = "list", .meth = .emit, .body = "https://undraw.co/illustrations\n", .kind = .text } };
