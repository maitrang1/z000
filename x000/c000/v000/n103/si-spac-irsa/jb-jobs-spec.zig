const reqs = @import("rq-reqs-make.zig"); pub const name = "si-spac-irsa"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "irsa.ipac.caltech.edu" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/TAP/sync?QUERY=SELECT+TOP+1+table_name+FROM+TAP_SCHEMA.tables&FORMAT=csv", .say = "up" }, .{ .name = "find", .meth = .get, .help = "adql", .argn = 1, .urlz = "https://{{c.host}}/TAP/sync?QUERY={{1}}&FORMAT=csv" } };
