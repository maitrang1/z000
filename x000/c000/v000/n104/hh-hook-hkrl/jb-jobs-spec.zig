const reqs = @import("rq-reqs-make.zig"); pub const name = "hh-hook-hkrl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "app.hookrelay.dev" }, .{ "path", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "json", .argn = 1, .urlz = "https://{{c.host}}/{{c.path}}", .body = "{{j1}}", .kind = .json, .live = true } };
