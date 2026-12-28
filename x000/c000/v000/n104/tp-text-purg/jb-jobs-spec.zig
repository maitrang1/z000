const reqs = @import("rq-reqs-make.zig"); pub const name = "tp-text-purg"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.purgomalum.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "filt", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/service/json?text={{1}}", .pick = "result" }, .{ .name = "chek", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/service/containsprofanity?text={{1}}" } };
