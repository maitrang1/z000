const reqs = @import("rq-reqs-make.zig"); pub const name = "ta-time-aive"; pub const hint = " - put the Aiven API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "aivenv1 {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.aiven.io/v1/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.aiven.io/v1/project/{{c.proj}}/service", .pick = "services[].service_name" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://api.aiven.io/v1/project/{{c.proj}}/service/{{1}}" } };
