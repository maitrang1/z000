const reqs = @import("rq-reqs-make.zig"); pub const name = "fb-font-befo"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "srch", .meth = .emit, .help = "word", .argn = 1, .body = "https://befonts.com/?s={{1}}\n", .kind = .text }, .{ .name = "page", .meth = .emit, .help = "slug", .argn = 1, .body = "https://befonts.com/{{1}}.html\n", .kind = .text } };
