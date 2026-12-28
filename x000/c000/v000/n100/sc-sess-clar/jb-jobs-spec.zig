const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-sess-clar"; pub const hint = " - put a data export API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.clarity.ms" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "pull", .meth = .get, .help = "days-1-to-3", .argn = 1, .urlz = "https://{{c.host}}/export-data/api/v1/project-live-insights?numOfDays={{1}}" } };
