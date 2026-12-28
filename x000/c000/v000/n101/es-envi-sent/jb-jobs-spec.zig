const reqs = @import("rq-reqs-make.zig"); pub const name = "es-envi-sent"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "catalogue.dataspace.copernicus.eu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/odata/v1/Products?$top=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "colt date", .argn = 2, .urlz = "https://{{c.host}}/odata/v1/Products?$filter=Collection/Name%20eq%20%27{{1}}%27%20and%20ContentDate/Start%20gt%20{{2}}T00:00:00.000Z&$top=10" } };
