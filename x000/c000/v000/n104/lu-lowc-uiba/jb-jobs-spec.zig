const reqs = @import("rq-reqs-make.zig"); pub const name = "lu-lowc-uiba"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "cloud.uibakery.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "hook", .meth = .post, .help = "path text", .argn = 2, .urlz = "https://{{c.host}}/{{p1}}", .body = "{\"text\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
