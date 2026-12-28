const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-font-fnsk"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .emit, .help = "text", .argn = 1, .body = "https://fontesk.com/?s={{1}}\n", .kind = .form } };
