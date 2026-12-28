const reqs = @import("rq-reqs-make.zig"); pub const name = "go-govt-open"; pub const hint = " - put the Open States API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-KEY", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://v3.openstates.org/jurisdictions?per_page=1", .say = "up" }, .{ .name = "bill", .meth = .get, .help = "juri word", .argn = 2, .urlz = "https://v3.openstates.org/bills?jurisdiction={{1}}&q={{2}}", .pick = "results[]" } };
