const reqs = @import("rq-reqs-make.zig"); pub const name = "vt-vect-tidb"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "mysql" }, .{ "cred", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "find", .meth = .exec, .help = "sql", .argn = 1, .body = "{{c.tool}} --defaults-extra-file={{c.cred}} --batch -e {{1}}" }, .{ .name = "runz", .meth = .exec, .help = "sql", .argn = 1, .body = "{{c.tool}} --defaults-extra-file={{c.cred}} --batch -e {{1}}", .live = true } };
