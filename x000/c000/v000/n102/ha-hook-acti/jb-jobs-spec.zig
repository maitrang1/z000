const reqs = @import("rq-reqs-make.zig"); pub const name = "ha-hook-acti"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "cloud.activepieces.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/flags", .say = "up" }, .{ .name = "send", .meth = .post, .help = "iden json", .argn = 2, .urlz = "https://{{c.host}}/api/v1/webhooks/{{1}}", .body = "{{j2}}", .kind = .json, .say = "sent", .live = true }, .{ .name = "test", .meth = .post, .help = "iden json", .argn = 2, .urlz = "https://{{c.host}}/api/v1/webhooks/{{1}}/test", .body = "{{j2}}", .kind = .json, .say = "sent", .live = true } };
