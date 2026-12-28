const reqs = @import("rq-reqs-make.zig"); pub const name = "vh-vuln-host"; pub const hint = " - put the hostedscan API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-HOSTEDSCAN-API-KEY", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.hostedscan.com/v1/targets", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.hostedscan.com/v1/scans" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.hostedscan.com/v1/scans/{{1}}" } };
