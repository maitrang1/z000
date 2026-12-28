const reqs = @import("rq-reqs-make.zig"); pub const name = "dl-dict-lexq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.lexique.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "outf", .argn = 1, .urlz = "https://{{c.host}}/databases/Lexique383/Lexique383.tsv", .save = 1 } };
