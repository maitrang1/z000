const reqs = @import("rq-reqs-make.zig"); pub const name = "ds-dyna-syno"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dns.google" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/resolve?name=synology.me&type=A", .say = "up" }, .{ .name = "look", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/resolve?name={{1}}.synology.me&type=A", .pick = "Answer[].data" } };
