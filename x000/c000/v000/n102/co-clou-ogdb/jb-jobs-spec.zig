const reqs = @import("rq-reqs-make.zig"); pub const name = "co-clou-ogdb"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "open", .meth = .emit, .body = "https://www.onlinegdb.com/\n", .kind = .text }, .{ .name = "lang", .meth = .emit, .help = "name", .argn = 1, .body = "https://www.onlinegdb.com/online_{{p1}}_compiler\n", .kind = .text } };
