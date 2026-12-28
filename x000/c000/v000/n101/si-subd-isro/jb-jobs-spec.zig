const reqs = @import("rq-reqs-make.zig"); pub const name = "si-subd-isro"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dns.google" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/resolve?name=isroot.in&type=A", .say = "up" }, .{ .name = "look", .meth = .get, .help = "name type", .argn = 2, .urlz = "https://{{c.host}}/resolve?name={{1}}.isroot.in&type={{2}}", .pick = "Answer[].data" } };
