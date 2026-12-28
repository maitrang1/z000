const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-clou-cdgr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "open", .meth = .emit, .body = "https://www.codeground.io/\n", .kind = .text } };
