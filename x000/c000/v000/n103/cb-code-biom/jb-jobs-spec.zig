const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-code-biom"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "indent-style line-width", .argn = 2, .body = "{\"formatter\":{\"enabled\":true,\"indentStyle\":\"{{1}}\",\"lineWidth\":{{j2}}},\"linter\":{\"enabled\":true,\"rules\":{\"recommended\":true}}}\n", .kind = .text } };
