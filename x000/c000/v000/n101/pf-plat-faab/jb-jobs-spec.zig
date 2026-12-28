const reqs = @import("rq-reqs-make.zig"); pub const name = "pf-plat-faab"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "init", .meth = .emit, .help = "fold", .argn = 1, .body = "cd \"{{1}}\" && npx @faable/faable login && npx @faable/faable deploy init\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "fold", .argn = 1, .body = "cd \"{{1}}\" && npx @faable/faable deploy\n", .kind = .text } };
