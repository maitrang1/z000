const reqs = @import("rq-reqs-make.zig"); pub const name = "sh-stat-harv"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "pack", .meth = .emit, .help = "fold outf", .argn = 2, .body = "cd \"{{1}}\" && zip -r \"{{2}}\" .\n", .kind = .text } };
