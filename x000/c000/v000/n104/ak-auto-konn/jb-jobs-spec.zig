const reqs = @import("rq-reqs-make.zig"); pub const name = "ak-auto-konn"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "path json", .argn = 2, .urlz = "https://{{c.hosn}}/{{p1}}", .body = "{{j2}}", .kind = .json, .say = "sent", .live = true }, .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" } };
