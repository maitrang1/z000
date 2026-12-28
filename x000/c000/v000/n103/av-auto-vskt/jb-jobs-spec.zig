const reqs = @import("rq-reqs-make.zig"); pub const name = "av-auto-vskt"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "flow.sokt.io" }, .{ "flid", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "data-json", .argn = 1, .urlz = "https://{{c.host}}/func/{{c.flid}}", .body = "{{j1}}", .kind = .json, .live = true } };
