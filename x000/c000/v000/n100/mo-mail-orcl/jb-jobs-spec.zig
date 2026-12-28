const reqs = @import("rq-reqs-make.zig"); pub const name = "mo-mail-orcl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "from to subject text", .argn = 4, .body = "From: {{1}}\r\nTo: {{2}}\r\nSubject: {{3}}\r\n\r\n{{4}}\r\n", .kind = .text } };
