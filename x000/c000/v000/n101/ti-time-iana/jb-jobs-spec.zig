const reqs = @import("rq-reqs-make.zig"); pub const name = "ti-time-iana"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "data.iana.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/time-zones/tzdb/version", .say = "up" }, .{ .name = "vers", .meth = .get, .urlz = "https://{{c.host}}/time-zones/tzdb/version" }, .{ .name = "zone", .meth = .get, .urlz = "https://{{c.host}}/time-zones/tzdb/zone1970.tab" }, .{ .name = "getz", .meth = .get, .help = "name outf", .argn = 2, .urlz = "https://{{c.host}}/time-zones/tzdb/{{1}}", .save = 2 } };
