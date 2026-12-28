const reqs = @import("rq-reqs-make.zig"); pub const name = "se-stok-eodh"; pub const hint = " - put an EODHD API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "eodhd.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/user?api_token={{k}}&fmt=json", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "symb", .argn = 1, .urlz = "https://{{c.host}}/api/eod/{{1}}?api_token={{k}}&fmt=json&order=d" } };
