const reqs = @import("rq-reqs-make.zig"); pub const name = "jb-jobs-blsz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.bls.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/publicAPI/v2/timeseries/data/LNS14000000?latest=true", .say = "up" }, .{ .name = "seri", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/publicAPI/v2/timeseries/data/{{1}}", .pick = "Results.series" } };
