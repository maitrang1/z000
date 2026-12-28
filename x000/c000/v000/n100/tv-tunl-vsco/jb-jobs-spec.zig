const reqs = @import("rq-reqs-make.zig"); pub const name = "tv-tunl-vsco"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "code" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "info", .meth = .exec, .body = "{{c.tool}} tunnel status" }, .{ .name = "open", .meth = .exec, .help = "name", .argn = 1, .body = "{{c.tool}} tunnel --accept-server-license-terms --name {{1}}", .live = true }, .{ .name = "stop", .meth = .exec, .body = "{{c.tool}} tunnel kill", .live = true } };
