const reqs = @import("rq-reqs-make.zig"); pub const name = "wp-webs-play"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "npx" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --no-install playwright --version" }, .{ .name = "shot", .meth = .exec, .help = "site out-file", .argn = 2, .body = "{{c.tool}} --no-install playwright screenshot --full-page {{1}} {{2}}", .live = true }, .{ .name = "save", .meth = .exec, .help = "site out-file", .argn = 2, .body = "{{c.tool}} --no-install playwright pdf {{1}} {{2}}", .live = true } };
