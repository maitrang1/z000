const reqs = @import("rq-reqs-make.zig"); pub const name = "pm-phot-mrgf"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .emit, .help = "text", .argn = 1, .body = "https://morguefile.com/photos/morguefile/1/{{1}}/pop\n", .kind = .text } };
