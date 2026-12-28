const reqs = @import("rq-reqs-make.zig"); pub const name = "eg-edge-gcor"; pub const hint = " - put the Gcore permanent API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "APIKey {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.gcore.com/fastedge/v1/apps", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.gcore.com/fastedge/v1/apps" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.gcore.com/fastedge/v1/apps/{{1}}" } };
