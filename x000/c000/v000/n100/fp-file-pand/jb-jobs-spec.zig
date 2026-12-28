const reqs = @import("rq-reqs-make.zig"); pub const name = "fp-file-pand"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "pandoc" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "conv", .meth = .exec, .help = "in-file out-file", .argn = 2, .body = "{{c.tool}} --sandbox -o {{2}} -- {{1}}", .live = true } };
