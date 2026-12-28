const reqs = @import("rq-reqs-make.zig"); pub const name = "il-imag-ligh"; pub const hint = " - put the auth token of your LitServe deployment in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/health", .say = "up" }, .{ .name = "make", .meth = .post, .help = "prmt outf", .argn = 2, .urlz = "https://{{c.hosn}}/predict", .body = "{\"prompt\":\"{{1}}\"}", .kind = .json, .save = 2, .live = true } };
