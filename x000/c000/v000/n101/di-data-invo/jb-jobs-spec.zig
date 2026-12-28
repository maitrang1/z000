const reqs = @import("rq-reqs-make.zig"); pub const name = "di-data-invo"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "tabl outf", .argn = 2, .body = "select * from {{1}} limit 100;\nlocal export results as \"{{2}}\" format csv\n", .kind = .text }, .{ .name = "link", .meth = .emit, .body = "https://www.invantive.com/\n", .kind = .text } };
