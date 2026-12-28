const reqs = @import("rq-reqs-make.zig"); pub const name = "bc-back-cohe"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "cohesivity.ai" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .body = "https://cohesivity.ai/\n", .kind = .text }, .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" } };
