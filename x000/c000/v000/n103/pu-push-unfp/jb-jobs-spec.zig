const reqs = @import("rq-reqs-make.zig"); pub const name = "pu-push-unfp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ntfy.sh" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "topic text", .argn = 2, .urlz = "https://{{c.host}}/{{p1}}", .body = "{{2}}", .kind = .text, .live = true, .say = "sent" } };
