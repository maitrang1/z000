const reqs = @import("rq-reqs-make.zig"); pub const name = "tg-time-graf"; pub const hint = " - put instanceid:token of the Grafana Cloud Prometheus in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/prom/api/v1/query?query=up", .say = "up" }, .{ .name = "find", .meth = .get, .help = "promql", .argn = 1, .urlz = "https://{{c.host}}/api/prom/api/v1/query?query={{1}}", .pick = "data.result" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/prom/api/v1/label/__name__/values", .pick = "data[]" } };
