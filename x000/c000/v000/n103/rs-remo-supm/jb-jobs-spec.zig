const reqs = @import("rq-reqs-make.zig"); pub const name = "rs-remo-supm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "down", .meth = .emit, .body = "https://www.supremocontrol.com/download/\n", .kind = .text }, .{ .name = "help", .meth = .emit, .body = "https://www.supremocontrol.com/help/\n", .kind = .text } };
