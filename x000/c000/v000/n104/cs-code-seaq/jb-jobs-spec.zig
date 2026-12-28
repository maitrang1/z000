const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-code-seaq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8080" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/healthz", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?format=json&q={{1}}", .pick = "results[].url" }, .{ .name = "code", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?format=json&categories=it&q={{1}}", .pick = "results[].url" } };
