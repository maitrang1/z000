const reqs = @import("rq-reqs-make.zig"); pub const name = "ws-webs-scdo"; pub const hint = " - put a Scrape.do token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.scrape.do" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/info?token={{k}}", .say = "up" }, .{ .name = "fetc", .meth = .get, .help = "url out-file", .argn = 2, .urlz = "https://{{c.host}}/?token={{k}}&url={{1}}", .save = 2 } };
