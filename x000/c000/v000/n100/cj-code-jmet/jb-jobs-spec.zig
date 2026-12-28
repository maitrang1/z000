const reqs = @import("rq-reqs-make.zig"); pub const name = "cj-code-jmet"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "jmeter" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "runz", .meth = .exec, .help = "plan-file result-file", .argn = 2, .body = "{{c.tool}} -n -t {{1}} -l {{2}}", .live = true } };
