const reqs = @import("rq-reqs-make.zig"); pub const name = "ep-envi-powr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "power.larc.nasa.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/temporal/daily/point?parameters=T2M&community=RE&longitude=106.7&latitude=10.77&start=20250101&end=20250101&format=JSON", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "lati long from-yyyymmdd to-yyyymmdd", .argn = 4, .urlz = "https://{{c.host}}/api/temporal/daily/point?parameters=T2M,ALLSKY_SFC_SW_DWN&community=RE&latitude={{1}}&longitude={{2}}&start={{3}}&end={{4}}&format=JSON", .pick = "properties.parameter" } };
