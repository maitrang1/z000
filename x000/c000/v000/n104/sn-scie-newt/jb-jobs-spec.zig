const reqs = @import("rq-reqs-make.zig"); pub const name = "sn-scie-newt"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "newton.vercel.app" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "calc", .meth = .get, .help = "oper expr", .argn = 2, .urlz = "https://{{c.host}}/api/v2/{{1}}/{{2}}", .pick = "result" } };
