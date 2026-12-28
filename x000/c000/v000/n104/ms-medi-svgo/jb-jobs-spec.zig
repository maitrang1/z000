const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-medi-svgo"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "file", .meth = .emit, .help = "srcz dest", .argn = 2, .body = "npx svgo \"{{1}}\" -o \"{{2}}\"\n", .kind = .text }, .{ .name = "fold", .meth = .emit, .help = "srcz dest", .argn = 2, .body = "npx svgo -f \"{{1}}\" -o \"{{2}}\"\n", .kind = .text } };
