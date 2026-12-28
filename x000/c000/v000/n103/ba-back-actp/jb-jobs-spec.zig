const reqs = @import("rq-reqs-make.zig"); pub const name = "ba-back-actp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cloud.activepieces.com" }, .{ "flow", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "runz", .meth = .post, .help = "data-json", .argn = 1, .urlz = "https://{{c.host}}/api/v1/webhooks/{{c.flow}}", .body = "{{j1}}", .kind = .json, .live = true } };
