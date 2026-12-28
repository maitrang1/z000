const reqs = @import("rq-reqs-make.zig"); pub const name = "ai-auto-intg"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "webhooks.integrately.com" }, .{ "path", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.host}}/{{c.path}}", .body = "{{j1}}", .kind = .json, .live = true } };
