const reqs = @import("rq-reqs-make.zig"); pub const name = "ar-anml-rdog"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "random.dog" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/woof.json", .say = "up" }, .{ .name = "woof", .meth = .get, .urlz = "https://{{c.host}}/woof.json", .pick = "url" } };
