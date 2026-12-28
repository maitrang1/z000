const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-econ-esta"; pub const hint = " - put an e-Stat app ID in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.e-stat.go.jp" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/rest/3.0/app/json/getStatsList?appId={{k}}&searchWord={{1}}&limit=20" }, .{ .name = "data", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/rest/3.0/app/json/getStatsData?appId={{k}}&statsDataId={{1}}&limit=100" } };
