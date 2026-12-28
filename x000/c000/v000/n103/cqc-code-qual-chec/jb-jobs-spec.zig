const reqs = @import("rq-reqs-make.zig"); pub const name = "cqc-code-qual-chec"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "checkstyle" }, .{ "rulz", "/google_checks.xml" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "chek", .meth = .exec, .help = "path", .argn = 1, .body = "{{c.tool}} -c {{c.rulz}} {{1}}" } };
