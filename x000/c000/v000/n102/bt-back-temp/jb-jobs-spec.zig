const reqs = @import("rq-reqs-make.zig"); pub const name = "bt-back-temp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "temporal" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "list", .meth = .exec, .body = "{{c.tool}} workflow list" }, .{ .name = "getz", .meth = .exec, .help = "iden", .argn = 1, .body = "{{c.tool}} workflow describe --workflow-id {{1}}" }, .{ .name = "kick", .meth = .exec, .help = "type queue iden", .argn = 3, .body = "{{c.tool}} workflow start --type {{1}} --task-queue {{2}} --workflow-id {{3}}", .live = true } };
