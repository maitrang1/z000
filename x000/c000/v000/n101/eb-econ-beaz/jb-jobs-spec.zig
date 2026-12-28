const reqs = @import("rq-reqs-make.zig"); pub const name = "eb-econ-beaz"; pub const hint = " - put a BEA user id key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "apps.bea.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/data?UserID={{k}}&method=GetDataSetList&ResultFormat=JSON", .say = "up" }, .{ .name = "gdpz", .meth = .get, .help = "year", .argn = 1, .urlz = "https://{{c.host}}/api/data?UserID={{k}}&method=GetData&datasetname=NIPA&TableName=T10101&Frequency=Q&Year={{1}}&ResultFormat=JSON" } };
