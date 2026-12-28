const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-code-brun"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "bru" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "runz", .meth = .exec, .help = "path", .argn = 1, .body = "{{c.tool}} run {{1}}", .live = true } };
