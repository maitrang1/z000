const reqs = @import("rq-reqs-make.zig"); pub const name = "pu-pate-unif"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .help = "word", .argn = 1, .body = "https://portal.unifiedpatents.com/patents?search={{1}}\n", .kind = .text }, .{ .name = "pate", .meth = .emit, .help = "numb", .argn = 1, .body = "https://portal.unifiedpatents.com/patents/patent/{{1}}\n", .kind = .text } };
