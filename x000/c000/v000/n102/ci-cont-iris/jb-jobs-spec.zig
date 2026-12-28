const reqs = @import("rq-reqs-make.zig"); pub const name = "ci-cont-iris"; pub const hint = " - put the Irisnet license key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "LICENSE-KEY", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.irisnet.de/", .say = "up" }, .{ .name = "chek", .meth = .post, .help = "link", .argn = 1, .urlz = "https://api.irisnet.de/v2/check-image?url={{1}}", .body = "{}", .kind = .json } };
