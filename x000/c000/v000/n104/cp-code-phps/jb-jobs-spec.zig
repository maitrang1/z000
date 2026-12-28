const reqs = @import("rq-reqs-make.zig"); pub const name = "cp-code-phps"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "phpstan --version" }, .{ .name = "scan", .meth = .exec, .help = "path", .argn = 1, .body = "phpstan analyse --no-progress --error-format=json {{1}}" } };
