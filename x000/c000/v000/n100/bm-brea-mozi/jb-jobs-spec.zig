const reqs = @import("rq-reqs-make.zig"); pub const name = "bm-brea-mozi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "monitor.mozilla.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/hibp/breaches", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/hibp/breaches", .pick = "[].Name" } };
