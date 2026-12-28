const reqs = @import("rq-reqs-make.zig"); pub const name = "aa-auto-airf"; pub const hint = " - put an Airflow API token (JWT) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8080" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/monitor/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/dags?limit=20" }, .{ .name = "runz", .meth = .post, .help = "dagz", .argn = 1, .urlz = "https://{{c.host}}/api/v2/dags/{{1}}/dagRuns", .body = "{\"logical_date\":null}", .kind = .json, .pick = "dag_run_id", .live = true } };
