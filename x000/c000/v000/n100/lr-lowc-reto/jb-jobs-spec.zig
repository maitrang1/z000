const reqs = @import("rq-reqs-make.zig"); pub const name = "lr-lowc-reto"; pub const hint = " - put the workflow webhook API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.retool.com" }, .{ "flow", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Workflow-Api-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "runz", .meth = .post, .help = "data-json", .argn = 1, .urlz = "https://{{c.host}}/v1/workflows/{{c.flow}}/startTrigger", .body = "{{j1}}", .kind = .json, .live = true } };
