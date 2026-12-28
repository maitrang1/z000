const reqs = @import("rq-reqs-make.zig"); pub const name = "vp-virt-paiz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "chek", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" } };
