const reqs = @import("rq-reqs-make.zig"); pub const name = "tp-tunl-pktr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "pktriot --version" }, .{ .name = "open", .meth = .exec, .help = "port", .argn = 1, .body = "pktriot http {{1}}", .live = true } };
