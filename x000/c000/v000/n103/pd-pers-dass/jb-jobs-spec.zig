const reqs = @import("rq-reqs-make.zig"); pub const name = "pd-pers-dass"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "home", .meth = .emit, .body = "https://www2.psy.unsw.edu.au/dass/\n", .kind = .text }, .{ .name = "down", .meth = .emit, .body = "https://www2.psy.unsw.edu.au/dass/down.htm\n", .kind = .text } };
