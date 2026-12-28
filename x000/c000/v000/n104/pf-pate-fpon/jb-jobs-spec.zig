const reqs = @import("rq-reqs-make.zig"); pub const name = "pf-pate-fpon"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .emit, .help = "text", .argn = 1, .body = "https://www.freepatentsonline.com/result.html?query_txt={{1}}\n", .kind = .form } };
