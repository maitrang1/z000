const reqs = @import("rq-reqs-make.zig"); pub const name = "pj-pate-jpoz"; pub const hint = " - put a JPO API access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ip-data.jpo.go.jp/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://ip-data.jpo.go.jp/api/patent/v1/app_progress/{{1}}" } };
