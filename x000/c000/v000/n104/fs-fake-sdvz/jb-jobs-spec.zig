const reqs = @import("rq-reqs-make.zig"); pub const name = "fs-fake-sdvz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "scpt", "sdv_gen.py" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "python3 --version" }, .{ .name = "make", .meth = .exec, .help = "rows out", .argn = 2, .body = "python3 {{c.scpt}} {{1}} {{2}}", .live = true } };
