const reqs = @import("rq-reqs-make.zig"); pub const name = "wk-weat-kmah"; pub const hint = " - put a KMA API Hub key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "apihub.kma.go.kr" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/typ01/url/kma_sfctm2.php?stn=108&authKey={{k}}", .say = "up" }, .{ .name = "obsv", .meth = .get, .help = "yyyymmddhhmm station", .argn = 2, .urlz = "https://{{c.host}}/api/typ01/url/kma_sfctm2.php?tm={{1}}&stn={{2}}&help=0&authKey={{k}}" } };
