const reqs = @import("rq-reqs-make.zig"); pub const name = "wn-weat-npow"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "power.larc.nasa.gov" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "dayz", .meth = .get, .help = "lati long from to", .argn = 4, .urlz = "https://{{c.host}}/api/temporal/daily/point?parameters=T2M,PRECTOTCORR&community=RE&latitude={{1}}&longitude={{2}}&start={{3}}&end={{4}}&format=JSON" } };
