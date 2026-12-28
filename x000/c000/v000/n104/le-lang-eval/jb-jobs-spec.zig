const reqs = @import("rq-reqs-make.zig"); pub const name = "le-lang-eval"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "case", .meth = .emit, .help = "name prmt want", .argn = 3, .body = "{\"name\":\"{{1}}\",\"input\":\"{{2}}\",\"expected\":\"{{3}}\"}\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "file", .argn = 1, .body = "npx evalship run {{1}}\n", .kind = .text } };
