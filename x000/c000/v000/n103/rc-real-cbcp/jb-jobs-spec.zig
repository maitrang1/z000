const reqs = @import("rq-reqs-make.zig"); pub const name = "rc-real-cbcp"; pub const hint = " - put app_user:password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "dbnm", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/{{c.dbnm}}/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.hosn}}/{{c.dbnm}}/{{1}}" }, .{ .name = "putz", .meth = .put, .help = "iden doc-json", .argn = 2, .urlz = "https://{{c.hosn}}/{{c.dbnm}}/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
