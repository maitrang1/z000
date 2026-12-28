const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-medi-sirv"; pub const hint = " - put the Sirv client id and secret as ID:SECRET in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://api.sirv.com/v2/token", .body = "{\"clientId\":\"{{k1}}\",\"clientSecret\":\"{{k2}}\"}", .kind = .json, .say = "up" }, .{ .name = "getz", .meth = .get, .help = "path out.", .argn = 2, .urlz = "https://{{c.host}}/{{p1}}", .save = 2 }, .{ .name = "thum", .meth = .get, .help = "path size out.", .argn = 3, .urlz = "https://{{c.host}}/{{p1}}?w={{2}}", .save = 3 } };
