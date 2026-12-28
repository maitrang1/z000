const reqs = @import("rq-reqs-make.zig"); pub const name = "cl-cert-lets"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "acme-v02.api.letsencrypt.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/directory", .say = "up" }, .{ .name = "dire", .meth = .get, .urlz = "https://{{c.host}}/directory" }, .{ .name = "logz", .meth = .get, .help = "domain", .argn = 1, .urlz = "https://crt.sh/?output=json&q={{1}}", .pick = "[].not_after" } };
