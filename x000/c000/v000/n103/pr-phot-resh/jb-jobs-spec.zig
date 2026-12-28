const reqs = @import("rq-reqs-make.zig"); pub const name = "pr-phot-resh"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .emit, .help = "word", .argn = 1, .body = "https://www.reshot.com/free-stock-photos/{{p1}}/\n", .kind = .text } };
