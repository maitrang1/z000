const reqs = @import("rq-reqs-make.zig"); pub const name = "vc-vehi-comm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "raw.githubusercontent.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/commaai/opendbc/master/README.md", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "name outf", .argn = 2, .urlz = "https://{{c.host}}/commaai/opendbc/master/opendbc/dbc/{{1}}.dbc", .save = 2 } };
