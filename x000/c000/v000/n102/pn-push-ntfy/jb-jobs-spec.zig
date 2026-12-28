const reqs = @import("rq-reqs-make.zig"); pub const name = "pn-push-ntfy"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "ntfy.sh" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/health", .say = "up" }, .{ .name = "list", .meth = .get, .help = "topc", .argn = 1, .urlz = "https://{{c.host}}/{{1}}/json?poll=1" }, .{ .name = "send", .meth = .post, .help = "topc text", .argn = 2, .urlz = "https://{{c.host}}/{{1}}", .body = "{{2}}", .kind = .text, .say = "sent", .live = true } };
